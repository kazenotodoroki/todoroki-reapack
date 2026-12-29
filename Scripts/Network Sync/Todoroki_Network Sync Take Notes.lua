-- @noindex
-- Todoroki Network Sync - Take Notes
-- Started by Network Sync with AUTO REC, or from the action list. Works without Network Sync too.
-- After each recording, the items of the take are named (part + number) and grouped, and a form asks:
--   KEEP (Enter)  the note is added to the name
--   REJECT        muted and red, can be kept again later from the grid
--   DELETE        items and audio files erased, no undo (second click to confirm)
-- The form opens when a recording starts. What you type while recording goes to the section being played when you type the
-- first letter (or to the one before, during the first 2 s of a section). Enter adds it.
-- Section comments are also take markers on the top track of the take.
--
-- Grid: one tab per song, one column per section, one row per lane. Click = select a take (LISTEN plays its
-- lane), double click a section or a whole take = write a comment.
--
-- Notes, answers and comments go to the same take on every machine that runs this script (through Network Sync).
-- While this script runs, REAPER's own "save / delete new files" window is off. It is turned off in
-- memory only, and put back when the script stops, so a crash does not leave it off.

local r = reaper
local SECTION, NS = "TodorokiTakeNotes", "TodorokiNetworkSync"
local WAIT = 2.0                      -- s: time allowed for the new items to appear
local FORM = r.GetExtState(SECTION, "cfg"):match("^0") and 0 or 2      -- 2 = popup at rec start, 0 = no popup
local by_ns = r.GetExtState(SECTION, "by_ns") ~= ""       -- started by Network Sync: stops with AUTO REC
local list_open = not by_ns or r.GetExtState(SECTION, "open") ~= ""
r.SetExtState(SECTION, "by_ns", "", false)
r.SetExtState(SECTION, "open", "", false)
r.SetExtState(SECTION, "quit", "", false)

-- ---- REAPER's own prompt (Preferences > Audio > Recording) ------------------------------
local prompt_saved, prompt_off
local function get_prompt()
  local ok, v = r.get_config_var_string("promptendrec")
  return ok and tonumber(v) or nil
end
local function set_prompt(v, write)
  if r.set_config_var_string then                       -- REAPER 7.74+
    r.set_config_var_string("promptendrec", tostring(v), write and 1 or 0)
  elseif r.SNM_SetIntConfigVar then                     -- older: SWS extension
    r.SNM_SetIntConfigVar("promptendrec", v)
  end
end
local function disable_prompt()
  local now = get_prompt()
  -- still 0 with a saved value: the last session did not end properly
  prompt_saved = now ~= 0 and now or tonumber(r.GetExtState(SECTION, "prompt"))
  if prompt_saved and prompt_saved ~= 0 then
    r.SetExtState(SECTION, "prompt", tostring(prompt_saved), true)
    if now ~= 0 then set_prompt(0, false) end
  end
  prompt_off = get_prompt() == 0
end
local function restore_prompt()
  if prompt_saved and prompt_saved ~= 0 and get_prompt() == 0 then set_prompt(prompt_saved, true) end
  if prompt_saved == nil or prompt_saved == 0 or get_prompt() == prompt_saved then
    r.DeleteExtState(SECTION, "prompt", true)
  end
  prompt_saved = nil
end

local known, project, version = {}, nil, nil
local recording, rec_t, stop_t = false, 0, nil

-- A take is known by its media file (a split keeps the same file), or by its GUID (MIDI).
local function key_of(take)
  local src = r.GetMediaItemTake_Source(take)
  while src do
    local parent = r.GetMediaSourceParent(src)
    if not parent then break end
    src = parent
  end
  local file = src and r.GetMediaSourceFileName(src, "") or ""
  if file ~= "" then return file end
  local _, guid = r.GetSetMediaItemTakeInfo_String(take, "GUID", "", false)
  return guid
end

local function each_take(fn)
  for i = 0, r.CountMediaItems(0) - 1 do
    local item = r.GetMediaItem(0, i)
    for t = 0, r.CountTakes(item) - 1 do
      local take = r.GetMediaItemTake(item, t)
      if take then fn(item, take) end
    end
  end
end

local function remember()
  known = {}
  each_take(function(_, take) known[key_of(take)] = true end)
  project = r.EnumProjects(-1)
  version = r.GetProjectStateChangeCount(0)
end

local function new_takes()
  local list = {}
  each_take(function(item, take)
    if not known[key_of(take)] then list[#list + 1] = { item = item, take = take } end
  end)
  return list
end

-- Same rule as Network Sync: a region that contains others is a song, those are its parts.
local function read_songs()
  local regs, i = {}, 0
  while true do
    local ret, isrgn, s, e, name, num = r.EnumProjectMarkers(i)
    if ret == 0 then break end
    if isrgn then
      regs[#regs + 1] = { s = s, e = e, num = num, parts = {},
                          name = name ~= "" and name or "Region " .. num }
    end
    i = i + 1
  end
  table.sort(regs, function(x, y)
    if math.abs(x.s - y.s) > 0.001 then return x.s < y.s end
    if x.e ~= y.e then return x.e > y.e end
    return x.num < y.num
  end)
  local songs, cur, names = {}, nil, {}
  for _, g in ipairs(regs) do
    if cur and g.s >= cur.s - 0.001 and g.e <= cur.e + 0.001 then
      cur.parts[#cur.parts + 1] = g
      names[g.name] = (names[g.name] or 0) + 1
      g.key = cur.name .. "/" .. g.name .. "~" .. names[g.name]        -- same key on every machine
    else
      cur, names = g, {}
      g.key = g.name .. "/"
      songs[#songs + 1] = g
    end
  end
  return songs
end

local function overlap(g, s, e)
  return math.max(0, math.min(g.e, e) - math.max(g.s, s))
end

-- Songs and sections covered between s and e: { { song, cols = { index, ... }, overlap }, ... }
-- A section counts when half of it is covered, or when it fills half of the take:
-- the pre-roll and a late stop do not count.
local function locate(s, e, songs)
  local all, best = {}, nil
  for _, g in ipairs(songs) do
    local c = overlap(g, s, e)
    if c > 0 then
      local p = { song = g, cols = {}, overlap = c }
      for i, part in ipairs(g.parts) do
        local o = overlap(part, s, e)
        if o > 0 and (o >= 0.5 * (part.e - part.s) or o >= 0.5 * (e - s)) then p.cols[#p.cols + 1] = i end
      end
      all[#all + 1] = p
      if not best or c > best.overlap then best = p end
    end
  end
  local places = {}
  for _, p in ipairs(all) do
    if p == best or p.overlap >= 0.5 * (p.song.e - p.song.s) or (#p.cols > 0 and p.overlap >= 0.25 * (e - s)) then
      places[#places + 1] = p
    end
  end
  return places, best
end

-- Counter key, song and section names of a new take
local function name_take(s, e)
  local places, best = locate(s, e, read_songs())
  if not best then return "R0", "No region", "Take" end
  if #places > 1 then
    return "R" .. places[1].song.num .. "-" .. places[#places].song.num, places[1].song.name,
           places[1].song.name .. " > " .. places[#places].song.name
  end
  local g, cols, ckey = best.song, best.cols, "R" .. best.song.num
  if #cols == 0 then return ckey, g.name, g.name end
  if #cols == #g.parts and #cols > 1 then return ckey .. "_T", g.name, "Full" end
  for _, i in ipairs(cols) do ckey = ckey .. "_" .. g.parts[i].num end
  local first, last = g.parts[cols[1]].name, g.parts[cols[#cols]].name
  return ckey, g.name, #cols == 1 and first or first .. " > " .. last
end

-- ---- Takes ------------------------------------------------------------------------
-- take = { uid, song, name, num, note, sec = { [section key] = comment }, state (K / X), time, list, prj }
-- Kept in the project, in each REAPER take.
local queue = {}          -- takes shown in the form, first one on screen
local current             -- take being recorded
local by_id = {}          -- takes of this session
local early = {}          -- answers received before the take was ready here
local outbox = {}
local takes, takes_ver, takes_prj, takes_t = {}, nil, nil, 0      -- list of the current project
local trash = {}          -- files to erase
local erase_later = {}    -- takes to erase when the recording is over
local songs = {}          -- songs of the current project
local form = { ch = {}, pos = 0 }      -- text typed in the form
local msg, msg_t = "", 0
local last_take          -- the grid goes to it
local wake = false        -- something changed: read the list again

local function say(s) msg, msg_t = s, r.time_precise() + 8 end

local function each_item(tk, fn)
  for _, p in ipairs(tk.list or {}) do
    if r.ValidatePtr2(tk.prj, p.item, "MediaItem*") and r.ValidatePtr2(tk.prj, p.take, "MediaItem_Take*") then
      fn(p.item, p.take)
    end
  end
end

local function get(take, key)
  local _, v = r.GetSetMediaItemTakeInfo_String(take, "P_EXT:TkNotes_" .. key, "", false)
  return v or ""
end
local function put(take, key, v) r.GetSetMediaItemTakeInfo_String(take, "P_EXT:TkNotes_" .. key, tostring(v), true) end

local function enc(v) return (v:gsub("[%%&=%c]", function(c) return string.format("%%%02X", c:byte()) end)) end
local function dec(v) return (v:gsub("%%(%x%x)", function(h) return string.char(tonumber(h, 16)) end)) end
local function pack_sec(sec)
  local keys, out = {}, {}
  for k in pairs(sec) do keys[#keys + 1] = k end
  table.sort(keys)
  for _, k in ipairs(keys) do out[#out + 1] = enc(k) .. "=" .. enc(sec[k]) end
  return table.concat(out, "&")
end
local function unpack_sec(v)
  local sec = {}
  for k, t in v:gmatch("([^&=]+)=([^&]*)") do sec[dec(k)] = dec(t) end
  return sec
end

local function join(a, b) return (a or "") ~= "" and a .. ", " .. b or b end

local function read_takes(force)
  local prj, ver = r.EnumProjects(-1), r.GetProjectStateChangeCount(0)
  if not force and not wake and prj == takes_prj and (ver == takes_ver or r.time_precise() - takes_t < 0.5) then return end
  takes, takes_prj, takes_ver, takes_t, wake = {}, prj, ver, r.time_precise(), false
  local map = {}
  songs = read_songs()
  each_take(function(item, take)
    local uid = get(take, "uid")
    if uid ~= "" then
      local tk = map[uid]
      if not tk then
        tk = by_id[uid] or { uid = uid }
        tk.prj, tk.list = prj, {}
        tk.name, tk.song, tk.note, tk.state = get(take, "name"), get(take, "song"), get(take, "note"), get(take, "state")
        tk.time = tonumber(get(take, "time")) or 0
        tk.num, tk.sec = get(take, "num"), unpack_sec(get(take, "sec"))
        map[uid], by_id[uid] = tk, tk
        takes[#takes + 1] = tk
      end
      tk.list[#tk.list + 1] = { item = item, take = take }
    end
  end)
  for _, tk in ipairs(takes) do                          -- place in the grid
    local s, e, lanes, lane, top = math.huge, 0, {}, nil, math.huge
    for _, p in ipairs(tk.list) do
      local pos, len = r.GetMediaItemInfo_Value(p.item, "D_POSITION"), r.GetMediaItemInfo_Value(p.item, "D_LENGTH")
      s, e = math.min(s, pos), math.max(e, pos + len)
      local tr = r.GetMediaItemTrack(p.item)
      p.track = r.GetMediaTrackInfo_Value(tr, "IP_TRACKNUMBER")
      top = math.min(top, p.track)
      if r.GetMediaTrackInfo_Value(tr, "I_FREEMODE") == 2 then
        p.lane = math.floor(r.GetMediaItemInfo_Value(p.item, "I_FIXEDLANE")) + 1
      end
      p.len = len
    end
    for _, p in ipairs(tk.list) do                       -- a comp lane holds shorter copies: keep the longest
      if p.track == top and p.lane then lanes[p.lane] = (lanes[p.lane] or 0) + p.len end
    end
    for l, len in pairs(lanes) do
      if not lane or len > lanes[lane] or (len == lanes[lane] and l > lane) then lane = l end
    end
    tk.s, tk.e, tk.lane, tk.top = s, e, lane, top
    tk.places = locate(s, e, songs)
  end
  table.sort(takes, function(a, b)                       -- oldest first
    if a.time ~= b.time then return a.time < b.time end
    return (tonumber(a.num) or 0) < (tonumber(b.num) or 0)
  end)
end

-- Sections covered by a take: { { key, name, s, e }, ... }, empty when it holds only one
local function sections_of(tk)
  local out = {}
  for _, p in ipairs(tk.places or {}) do
    for _, i in ipairs(p.cols) do
      local g = p.song.parts[i]
      out[#out + 1] = { key = g.key, name = g.name, s = g.s, e = g.e }
    end
  end
  return #out > 1 and out or {}
end

-- Section comments as take markers, on the top track only. Only touches the markers made here.
local function write_markers(tk)
  local sections = sections_of(tk)
  each_item(tk, function(item, take)
    if r.GetMediaTrackInfo_Value(r.GetMediaItemTrack(item), "IP_TRACKNUMBER") ~= tk.top then return end
    local mine = unpack_sec(get(take, "mk"))
    for i = r.GetNumTakeMarkers(take) - 1, 0, -1 do
      local _, name = r.GetTakeMarker(take, i)
      if mine[name] then r.DeleteTakeMarker(take, i) end
    end
    mine = {}
    local pos, len = r.GetMediaItemInfo_Value(item, "D_POSITION"), r.GetMediaItemInfo_Value(item, "D_LENGTH")
    local offs, rate = r.GetMediaItemTakeInfo_Value(take, "D_STARTOFFS"), r.GetMediaItemTakeInfo_Value(take, "D_PLAYRATE")
    for _, sc in ipairs(sections) do
      local c = tk.sec[sc.key]
      if c and c ~= "" and sc.s < pos + len and sc.e > pos then
        local name = sc.name .. ": " .. c
        r.SetTakeMarker(take, -1, name, offs + (math.max(sc.s, pos) - pos) * rate)
        mine[name] = "1"
      end
    end
    put(take, "mk", pack_sec(mine))
  end)
end

local function label(tk)
  return (tk.state == "X" and "REJECTED " or "") .. tk.name .. ((tk.note or "") ~= "" and " - " .. tk.note or "")
end

local function file_in_use(file)
  local i = 0
  while true do
    local prj = r.EnumProjects(i)
    if not prj then return false end
    for n = 0, r.CountMediaItems(prj) - 1 do
      local item = r.GetMediaItem(prj, n)
      for t = 0, r.CountTakes(item) - 1 do
        local take = r.GetMediaItemTake(item, t)
        if take and key_of(take) == file then return true end
      end
    end
    i = i + 1
  end
end

local function erase(tk)                                 -- items, then files
  if not tk.list or not r.ValidatePtr(tk.prj, "ReaProject*") then return end
  local files, seen, selected = {}, {}, {}
  each_item(tk, function(_, take)
    local f = key_of(take)
    if f:find("[/\\]") and not seen[f] then seen[f] = true files[#files + 1] = f end
  end)
  for i = 0, r.CountSelectedMediaItems(tk.prj) - 1 do selected[#selected + 1] = r.GetSelectedMediaItem(tk.prj, i) end
  r.Undo_BeginBlock2(tk.prj)
  r.PreventUIRefresh(1)
  each_item(tk, function(item, take)
    if r.CountTakes(item) == 1 then
      r.DeleteTrackMediaItem(r.GetMediaItemTrack(item), item)
    else                                                 -- older takes in the same item: remove this one only
      r.SelectAllMediaItems(tk.prj, false)
      r.SetMediaItemSelected(item, true)
      r.SetActiveTake(take)
      r.Main_OnCommandEx(40129, 0, tk.prj)               -- Take: Delete active take from items
    end
  end)
  r.SelectAllMediaItems(tk.prj, false)
  for _, item in ipairs(selected) do
    if r.ValidatePtr2(tk.prj, item, "MediaItem*") then r.SetMediaItemSelected(item, true) end
  end
  r.PreventUIRefresh(-1)
  r.UpdateArrange()
  r.Undo_EndBlock2(tk.prj, "Take Notes: delete " .. tk.name .. " (audio files erased)", -1)
  for _, f in ipairs(files) do                           -- never a file that is still used by an open project
    if not file_in_use(f) then trash[#trash + 1] = { file = f, t = r.time_precise() } end
  end
  by_id[tk.uid] = nil
  wake = true
end

local function exists(f)
  local h = io.open(f, "rb")
  if h then h:close() return true end
  return false
end

local trash_t = 0
local function empty_trash()                             -- REAPER may keep a file open for a moment: try again
  if #trash == 0 or r.time_precise() < trash_t then return end
  trash_t = r.time_precise() + 0.5
  for i = #trash, 1, -1 do
    local f = trash[i].file
    local peaks = r.GetPeakFileName(f)
    os.remove(f)
    if not exists(f) then
      if peaks and peaks ~= f and peaks:lower():match("%.reapeaks$") then os.remove(peaks) end
      table.remove(trash, i)
    elseif r.time_precise() - trash[i].t > 20 then
      say("Could not erase " .. f:match("[^/\\]+$"))
      table.remove(trash, i)
    end
  end
end

-- a = { k = K / X / D, note } for the take, or { k = S, key, note } for one section
local function apply(tk, a)
  if a.k == "S" then
    tk.sec = tk.sec or {}
    tk.sec[a.key] = a.note ~= "" and a.note or nil
    if not tk.list or not r.ValidatePtr(tk.prj, "ReaProject*") then return end
    r.Undo_BeginBlock2(tk.prj)
    each_item(tk, function(_, take) put(take, "sec", pack_sec(tk.sec)) end)
    write_markers(tk)
    r.UpdateArrange()
    r.Undo_EndBlock2(tk.prj, "Take Notes: " .. tk.name .. ", " .. a.key, -1)
    wake = true
    return
  end
  if a.k == "D" then
    if recording or stop_t then erase_later[#erase_later + 1] = tk else erase(tk) end
    return
  end
  if not r.ValidatePtr(tk.prj, "ReaProject*") then return end
  local was = tk.state
  tk.state, tk.note = a.k, a.note
  r.Undo_BeginBlock2(tk.prj)
  each_item(tk, function(item, take)
    r.GetSetMediaItemTakeInfo_String(take, "P_NAME", label(tk), true)
    put(take, "note", a.note) put(take, "state", a.k)
    if r.CountTakes(item) == 1 then                      -- never mute older takes of the same item
      if a.k == "X" then
        r.SetMediaItemInfo_Value(item, "B_MUTE", 1)
        r.SetMediaItemInfo_Value(item, "I_CUSTOMCOLOR", r.ColorToNative(200, 45, 45) | 0x1000000)
      elseif was == "X" then
        r.SetMediaItemInfo_Value(item, "B_MUTE", 0)
        r.SetMediaItemInfo_Value(item, "I_CUSTOMCOLOR", 0)
      end
    end
  end)
  r.UpdateArrange()
  r.Undo_EndBlock2(tk.prj, "Take Notes: " .. label(tk), -1)
  wake = true
end

local function unqueue(tk)
  for i, q in ipairs(queue) do
    if q == tk then table.remove(queue, i) return end
  end
end

local function send(tk, a)
  if tk.uid and tk.uid:match("^%d") then
    outbox[#outbox + 1] = tk.uid .. " " .. a.k .. " " .. (a.k == "S" and enc(a.key) .. "=" .. enc(a.note) or a.note)
  end
end

local function change(tk, a)                             -- made on this machine
  apply(tk, a)
  send(tk, a)
end
local function answer(tk, k, note)
  unqueue(tk)
  change(tk, { k = k, note = note })
end

-- Id given by Network Sync to the recording that started at rec_t, or nil
local function sync_id()
  local id, t = r.GetExtState(NS, "take"):match("^(%S+) (%S+)$")
  if id and math.abs(tonumber(t) - rec_t) < 1 then return id end
end

local function start_take()
  current = { prj = r.EnumProjects(-1), song = "", name = "Recording ...", note = "", sec = {} }
  if FORM == 2 then queue[#queue + 1] = current end
end

local function finish_take(list)
  local tk = current or { prj = r.EnumProjects(-1), note = "", sec = {} }
  current = nil
  local s, e = math.huge, 0
  for _, p in ipairs(list) do
    local pos = r.GetMediaItemInfo_Value(p.item, "D_POSITION")
    s = math.min(s, pos)
    e = math.max(e, pos + r.GetMediaItemInfo_Value(p.item, "D_LENGTH"))
  end
  local ckey, song, part = name_take(s, e)
  local _, val = r.GetProjExtState(0, SECTION, ckey)
  local num = (tonumber(val) or 0) + 1
  tk.list, tk.song, tk.name, tk.state = list, song, part .. " #" .. num, "K"
  tk.num = tostring(num)
  tk.uid = sync_id() or string.format("L%d_%.3f", os.time(), r.time_precise())
  tk.time = os.time()

  r.Undo_BeginBlock()
  r.SetProjExtState(0, SECTION, ckey, tostring(num))
  local group = 0
  for i = 0, r.CountMediaItems(0) - 1 do
    group = math.max(group, r.GetMediaItemInfo_Value(r.GetMediaItem(0, i), "I_GROUPID"))
  end
  each_item(tk, function(item, take)
    r.GetSetMediaItemTakeInfo_String(take, "P_NAME", tk.name, true)
    put(take, "uid", tk.uid) put(take, "name", tk.name) put(take, "song", tk.song)
    put(take, "state", "K") put(take, "time", tk.time) put(take, "num", num)
    r.SetMediaItemInfo_Value(item, "I_GROUPID", math.floor(group) + 1)
  end)
  r.UpdateArrange()
  r.Undo_EndBlock("Take Notes: " .. tk.name, -1)

  by_id[tk.uid] = tk
  wake = true
  read_takes(true)                                       -- fills the place of the take
  local queued, valid, sections = false, {}, sections_of(tk)
  for _, q in ipairs(queue) do if q == tk then queued = true end end
  for _, sc in ipairs(sections) do valid[sc.key] = true end
  for key, c in pairs(tk.typed or {}) do
    if valid[key] then change(tk, { k = "S", key = key, note = c })
    else                                                 -- section not really in the take, or only one: whole take
      tk.note_typed = join(tk.note_typed, #sections > 0 and tk.labels[key] .. ": " .. c or c)
    end
  end
  tk.typed = nil
  if tk.note_typed and not queued then change(tk, { k = "K", note = tk.note_typed }) tk.note_typed = nil end
  for _, a in ipairs(early[tk.uid] or {}) do
    if a.k ~= "S" then unqueue(tk) tk.done = true end
    apply(tk, a)
  end
  early[tk.uid] = nil
  last_take = tk
end

local function cancel_take()                             -- nothing was recorded, or it was deleted
  if current then unqueue(current) current = nil end
end

-- ---- Exchange with Network Sync ------------------------------------------------------
local function exchange()
  if #outbox > 0 then
    local alive = tonumber(r.GetExtState(NS, "alive")) or -1
    if alive < 0 or r.time_precise() - alive > 30 then
      outbox = {}                                        -- Network Sync is not running
    elseif r.GetExtState(NS, "note_out") == "" then
      r.SetExtState(NS, "note_out", table.remove(outbox, 1), false)
    end
  end
  local inbox = r.GetExtState(NS, "note_in")
  if inbox == "" then return end
  r.SetExtState(NS, "note_in", "", false)
  read_takes(true)
  for line in inbox:gmatch("[^\n]+") do
    local id, k, note = line:match("^(%S+) ([KXDS]) ?(.*)$")
    if id then
      local a, tk = { k = k, note = note }, by_id[id]
      if k == "S" then
        local key, c = note:match("^([^=]+)=(.*)$")
        a.key, a.note = dec(key or ""), dec(c or "")
      end
      if not tk then
        early[id] = early[id] or {}
        table.insert(early[id], a)
      elseif k == "S" then
        apply(tk, a)
      elseif k == "D" or not (queue[1] == tk and #form.ch > 0 and table.concat(form.ch) ~= (tk.note or "")) then
        unqueue(tk)                                      -- a note being typed here is not lost
        apply(tk, a)
      end
    end
  end
end

-- ---- Playback: which section, which take ---------------------------------------------------
local REACT = 2.0                                        -- s: typing just after a change of section
local play_from, play_last, playing = 0, 0, false
local function watch_play()
  local ps = r.GetPlayState()
  local pos = r.GetPlayPosition()
  if ps & 5 ~= 0 then
    if not playing or pos < play_last - 0.05 or pos > play_last + 1 then play_from = pos end   -- start, loop or jump
    play_last, playing = pos, true
  else
    playing = false
  end
end

-- Section played at pos. During its first seconds: the one before, if it was really played.
local function section_at(pos, sections)
  local cur, prev
  for _, sc in ipairs(sections) do
    if pos >= sc.s - 0.001 then prev, cur = cur, sc end
  end
  if cur and prev and pos - cur.s < REACT and cur.s - math.max(prev.s, play_from) >= math.min(4, 0.5 * (prev.e - prev.s)) then
    return prev
  end
  return cur
end

local function sections_here(pos)                        -- while recording: sections of the song being played
  for _, g in ipairs(read_songs()) do
    if pos >= g.s - 0.001 and pos < g.e and #g.parts > 0 then return g.parts end
  end
  return {}
end

local function listen(tk, from)                          -- same as pressing play / stop on this machine
  if r.GetPlayState() ~= 0 then r.OnStopButton() return end
  if tk and tk.list then                                 -- makes sure that this take is the one that plays
    local start
    each_item(tk, function(item, take)
      if r.GetMediaTrackInfo_Value(r.GetMediaItemTrack(item), "I_FREEMODE") == 2 then
        r.SetMediaItemInfo_Value(item, "C_LANEPLAYS", 1)
      end
      if r.CountTakes(item) > 1 then r.SetActiveTake(take) end
      start = math.min(start or math.huge, r.GetMediaItemInfo_Value(item, "D_POSITION"))
    end)
    r.UpdateArrange()
    if start then r.SetEditCurPos(math.max(start, from or start), true, false) end
  end
  r.OnPlayButton()
end

-- ---- Text field ------------------------------------------------------------------------
local K = { left = 1818584692, right = 1919379572, home = 1752132965, ["end"] = 6647396, del = 6579564 }

local function set_text(f, v)
  f.ch = {}
  if not utf8.len(v) then v = v:gsub("[\128-\255]", "?") end
  for _, c in utf8.codes(v) do f.ch[#f.ch + 1] = utf8.char(c) end
  f.pos = #f.ch
end
local function get_text(f) return table.concat(f.ch) end
local function insert(f, v)
  if not utf8.len(v) then return end
  for _, c in utf8.codes(v) do
    if #f.ch < 200 and c >= 32 and c ~= 127 then f.pos = f.pos + 1 table.insert(f.ch, f.pos, utf8.char(c)) end
  end
end
local function printable(c, u)                           -- character of a key, or nil
  if c >= 1 and c < 32 then return end
  if u == 0 and (c >> 24) == 0x75 then u = c & 0xFFFFFF end
  if u == 0 and c >= 32 and c < 256 then u = c end
  if u >= 32 and u ~= 127 and u < 0x110000 and not (u >= 0xD800 and u < 0xE000) then return utf8.char(u) end
end

local function text_key(f, c, u)
  if c == 8 then if f.pos > 0 then table.remove(f.ch, f.pos) f.pos = f.pos - 1 end
  elseif c == K.del then if f.pos < #f.ch then table.remove(f.ch, f.pos + 1) end
  elseif c == K.left then f.pos = math.max(0, f.pos - 1)
  elseif c == K.right then f.pos = math.min(#f.ch, f.pos + 1)
  elseif c == K.home then f.pos = 0
  elseif c == K["end"] then f.pos = #f.ch
  elseif c == 22 and r.CF_GetClipboard then insert(f, (r.CF_GetClipboard(""):gsub("%c+", " ")))
  else
    local p = printable(c, u)
    if p then insert(f, p) end
  end
end

local function draw_text(f, x, y, w, h, active)
  local first = 1                                        -- hides the beginning when the caret is too far
  while first <= f.pos and gfx.measurestr(table.concat(f.ch, "", first, f.pos)) > w - 14 do first = first + 1 end
  gfx.x, gfx.y = x + 5, y
  gfx.drawstr(table.concat(f.ch, "", first), 4, x + w - 3, y + h)
  if active and math.floor(r.time_precise() * 2) % 2 == 0 then
    local cx = x + 5 + (f.pos >= first and gfx.measurestr(table.concat(f.ch, "", first, f.pos)) or 0)
    gfx.rect(cx, y + 5, 2, h - 10)
  end
end

-- ---- Window: small form, and grid when asked. Does not block REAPER or Network Sync ----------
local FORM_W, GRID_W, GRID_H = 440, 900, 420
local open, shape, shape_t, size_h = false, "", 0, 0
local dock = tonumber(r.GetExtState(SECTION, "dock")) or 0
local last_cap, click = 0, false
local sure, sure_t = nil, 0                              -- button waiting for a second click
local quit = false
local head                                               -- take shown in the form
local edit                                               -- cell being edited: { tk, kind, key, ch, pos }

local function over(x, y, w, h)
  return gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= y and gfx.mouse_y < y + h
end
local function button(label, x, y, w, h, red, g, b)
  gfx.set(red, g, b); gfx.rect(x, y, w, h)
  gfx.set(1, 1, 1); gfx.x, gfx.y = x, y
  gfx.drawstr(label, 1 | 4, x + w, y + h)
  if click and over(x, y, w, h) then click = false return true end
end
local function sure_button(id, label, question, ...)     -- true on the second click within 4 s
  local asked = sure == id and r.time_precise() < sure_t
  if button(asked and question or label, ...) then
    if asked then sure = nil return true end
    sure, sure_t = id, r.time_precise() + 4
  end
end

local function save_pos()                                -- the form and the grid each have their place
  local d, x, y = gfx.dock(-1, 0, 0, 0, 0)
  if x and d & 1 == 0 then
    r.SetExtState(SECTION, shape == "G" and "gpos" or "pos", math.floor(x) .. "," .. math.floor(y), true)
  end
end

-- ---- Form ------------------------------------------------------------------------------
-- While recording, form.target = section being played: it gets what is typed. At stop, the whole take gets it.
local function form_store(tk)                            -- text of the field to its section
  local v, t = get_text(form), form.target
  if v == "" then return end
  if form.whole then t = nil end
  if not t then tk.note_typed = join(tk.note_typed, v) return end          -- outside the sections
  tk.typed, tk.labels, tk.order = tk.typed or {}, tk.labels or {}, tk.order or {}
  if not tk.typed[t.key] then tk.order[#tk.order + 1] = t.key end
  tk.typed[t.key] = join(tk.typed[t.key], v)
  tk.sec[t.key], tk.labels[t.key] = tk.typed[t.key], t.name
end
local function form_load(tk)
  form.target = nil
  set_text(form, tk.note_typed or tk.note or "")
end

local function form_answer(tk, k)
  local note = get_text(form)
  tk.note_typed = nil
  answer(tk, k, note)
end

local function form_key(tk, c, u)
  local rec = tk == current
  if c == 27 then                                        -- a new take is kept, without note
    tk.note_typed = nil
    unqueue(tk)
  elseif c == 13 then
    if rec then form_store(tk) set_text(form, "") form.whole = false else form_answer(tk, "K") end
  elseif c == 9 then
    if rec and form.target then form.whole = not form.whole end
  elseif c == 32 and #form.ch == 0 then listen(not rec and tk or nil)
  else text_key(form, c, u) end
end

local function comments_of(tk)                           -- lines under the field
  local list = {}
  if tk.typed then
    for _, key in ipairs(tk.order) do list[#list + 1] = tk.labels[key] .. ": " .. tk.sec[key] end
  else
    for _, sc in ipairs(sections_of(tk)) do
      if tk.sec[sc.key] then list[#list + 1] = sc.name .. ": " .. tk.sec[sc.key] end
    end
  end
  if tk == current and tk.note_typed then list[#list + 1] = "Whole take: " .. tk.note_typed end
  while #list > 5 do table.remove(list, 1) end
  return list
end
local function form_height(tk)
  return (tk == current and 128 or 134) + 18 * #comments_of(tk)
end

local function draw_form(tk)                             -- same look as the Network Sync window
  local rec = tk == current
  if rec then gfx.set(1, 0.37, 0.37) gfx.rect(12, 11, 9, 9) else gfx.set(0.78, 0.78, 0.8) end
  gfx.x, gfx.y = rec and 30 or 12, 4
  gfx.drawstr((tk.song ~= "" and tk.song .. "  |  " or "") .. (tk.state == "X" and "REJECTED " or "") .. tk.name
    .. (#queue > 1 and "   (+" .. #queue - 1 .. " waiting)" or ""), 4, gfx.w - 120, 27)
  if button(list_open and "HIDE NOTES" or "VIEW NOTES", gfx.w - 116, 5, 106, 22, 0.23, 0.23, 0.25) then
    list_open, edit = not list_open, nil
    return
  end
  local y = 34
  if rec then
    local t = form.target
    local on = t and not form.whole
    if t and button("Section: " .. t.name, 10, y, 200, 24, on and 0.27 or 0.23, on and 0.59 or 0.23, on and 1 or 0.25) then
      form.whole = false
    end
    if button("Whole take", t and 216 or 10, y, 100, 24, on and 0.23 or 0.27, on and 0.23 or 0.59, on and 0.25 or 1) then
      form.whole = true
    end
    y = y + 30
  end
  gfx.set(0.17, 0.17, 0.185); gfx.rect(10, y, gfx.w - 20, 30)
  if not edit then gfx.set(0.27, 0.59, 1) gfx.rect(10, y, gfx.w - 20, 30, 0) end
  gfx.set(1, 1, 1)
  draw_text(form, 10, y, gfx.w - 20, 30, not edit)
  y = y + 34
  gfx.set(0.4, 0.68, 1)
  for _, line in ipairs(comments_of(tk)) do
    gfx.x, gfx.y = 12, y
    gfx.drawstr(line, 4, gfx.w - 8, y + 18)
    y = y + 18
  end
  gfx.x, gfx.y = 12, y
  if sure == "form" and r.time_precise() < sure_t then
    gfx.set(1, 0.6, 0.3); gfx.drawstr("Erases the audio files, on every machine. No undo.", 4, gfx.w - 8, y + 22)
  else
    gfx.set(0.55, 0.55, 0.58)
    gfx.drawstr(rec and "Enter = add    Tab = section / whole take" or "Enter = keep    Esc = no note    Space (empty) = play / stop",
      4, gfx.w - 8, y + 22)
  end
  y = y + 26
  if rec then return end
  local bw = math.min(130, (gfx.w - 38) / 4)
  if button("KEEP", 10, y, bw, 28, 0.18, 0.55, 0.31) then form_answer(tk, "K") return end
  if button("REJECT", 16 + bw, y, bw, 28, 0.72, 0.42, 0.12) then form_answer(tk, "X") return end
  if sure_button("form", "DELETE", "SURE ?", 22 + 2 * bw, y, bw, 28, 0.75, 0.24, 0.24) then
    set_text(form, "") tk.note_typed = nil
    answer(tk, "D", "")
    return
  end
  if button(r.GetPlayState() ~= 0 and "STOP" or "LISTEN", 28 + 3 * bw, y, bw, 28, 0.23, 0.23, 0.25) then listen(tk) end
end

local function update_form(tk)                           -- before the keys: take on screen, target
  if tk ~= head then
    if head and head.uid and by_id[head.uid] and #form.ch > 0 then head.note_typed = get_text(form) end
    head = tk
    sure = nil
    form.whole = false
    if tk then
      if tk == current then form.target = nil set_text(form, "") else form_load(tk) end
      form.was_rec = tk == current
    end
  end
  if not tk then return end
  if tk == current then
    if recording then
      local sections = sections_here(r.GetPlayPosition())
      if #form.ch == 0 then form.target = section_at(r.GetPlayPosition(), sections) end
    end
  elseif form.was_rec then                               -- the recording is over
    form.was_rec = false
    local t, v = not form.whole and form.target or nil, get_text(form)
    if v ~= "" then                                      -- comment not finished at stop: to its section
      local ok
      for _, sc in ipairs(sections_of(tk)) do if t and sc.key == t.key then ok = true end end
      if ok then change(tk, { k = "S", key = t.key, note = join(tk.sec[t.key], v) })
      else tk.note_typed = join(tk.note_typed, v) end
    end
    form_load(tk)
  end
end

-- ---- Grid ------------------------------------------------------------------------------
local LAB, ROW, SROW, COL = 42, 26, 24, 130              -- row labels, heights, smallest column
local tab                                                -- song number shown, 0 = takes outside regions
local grid = { lines = {}, cols = {}, ver = nil }
local sel                                                -- { uid, kind = note / sec, key, col }
local sx, sy, reveal = 0, 0, false
local last_cell, last_cell_t = nil, 0

local function cell_text(c)
  local tk = c.tk
  if c.kind == "sec" then return tk.sec[c.key] or "" end
  return tk.note or ""
end

local function build_grid()                              -- lines = { h, y, label, cells = { [col] = cell } }
  local song, tabs = nil, {}
  for _, g in ipairs(songs) do
    for _, tk in ipairs(takes) do
      local here
      for _, p in ipairs(tk.places) do if p.song == g then here = true end end
      if here then tabs[#tabs + 1] = { num = g.num, name = g.name, song = g } break end
    end
  end
  for _, tk in ipairs(takes) do
    if #tk.places == 0 then tabs[#tabs + 1] = { num = 0, name = "No region" } break end
  end
  local found
  for _, t in ipairs(tabs) do if t.num == tab then found = t end end
  found = found or tabs[1]
  tab, song = found and found.num, found and found.song
  local cols = song and (#song.parts > 0 and song.parts or { song }) or found and { { name = "Takes", key = "" } } or {}
  local rows = {}
  for _, tk in ipairs(takes) do
    local c1, c2, multi
    if not song then if #tk.places == 0 then c1, c2 = 1, 1 end
    else
      for _, p in ipairs(tk.places) do
        if p.song == song then
          c1, c2 = p.cols[1] or 1, p.cols[#p.cols] or 1
          if #p.cols == 0 and #song.parts > 0 then       -- less than half of any section: the closest one
            local o = -1
            for i, g in ipairs(song.parts) do
              local v = overlap(g, tk.s, tk.e)
              if v > o then o, c1, c2 = v, i, i end
            end
          end
          multi = #sections_of(tk) > 0 and #p.cols > 0
        end
      end
    end
    if c1 and found then
      local row
      for _, w in ipairs(rows) do
        if tk.lane and w.lane == tk.lane and not row then
          row = w
          for c = c1, c2 do if w.used[c] then row = nil end end
        end
      end
      if not row then row = { lane = tk.lane, used = {}, list = {}, n = #rows } rows[#rows + 1] = row end
      for c = c1, c2 do row.used[c] = true end
      row.list[#row.list + 1] = { tk = tk, c1 = c1, c2 = c2, multi = multi }
    end
  end
  table.sort(rows, function(a, b)
    if (a.lane or 1e6) ~= (b.lane or 1e6) then return (a.lane or 1e6) < (b.lane or 1e6) end
    return a.n < b.n
  end)
  local lines = {}
  for i, row in ipairs(rows) do
    local one, two = { h = ROW, label = tostring(row.lane or i), cells = {} }, { h = SROW, cells = {} }
    local any
    for _, p in ipairs(row.list) do
      local cell = { tk = p.tk, kind = "note", c1 = p.c1, c2 = p.c2 }
      for c = p.c1, p.c2 do
        one.cells[c] = cell
        if p.multi then
          any = true
          two.cells[c] = { tk = p.tk, kind = "sec", key = cols[c].key, s = cols[c].s, c1 = c, c2 = c }
        end
      end
    end
    lines[#lines + 1] = one
    if any then lines[#lines + 1] = two else one.h = ROW + 2 end
  end
  grid = { lines = lines, cols = cols, tabs = tabs }
end

local function find_sel()                                -- line and cell of the selection
  if not sel then return end
  for i, l in ipairs(grid.lines) do
    for c, cell in pairs(l.cells) do
      if cell.tk.uid == sel.uid and cell.kind == sel.kind and (cell.kind == "note" or cell.key == sel.key)
        and (cell.kind == "sec" or c == math.max(cell.c1, math.min(cell.c2, sel.col))) then return i, cell end
    end
  end
end
local function select_cell(cell, col)
  sel = { uid = cell.tk.uid, kind = cell.kind, key = cell.key, col = col or cell.c1 }
  reveal = true
end

local function set_cell(tk, kind, key, v)
  local old = kind == "sec" and (tk.sec[key] or "") or kind == "note" and (tk.note or "")
  if old == v then return end
  if kind == "sec" then change(tk, { k = "S", key = key, note = v })
  else change(tk, { k = tk.state == "X" and "X" or "K", note = v }) end
  if kind == "note" then                                 -- same take in the form
    tk.note_typed = nil
    if tk == head then set_text(form, v) end
  end
end
local function commit_edit()
  local e = edit
  edit = nil
  if e and by_id[e.tk.uid] then set_cell(e.tk, e.kind, e.key, get_text(e)) end
end
local function start_edit(cell)
  edit = { tk = cell.tk, kind = cell.kind, key = cell.key }
  set_text(edit, cell_text(cell))
end

local function set_state(tk, k)
  if tk and tk == queue[1] and tk ~= current then form_answer(tk, k) return end        -- the form waits for this take
  if tk then unqueue(tk) end
  if tk and tk.state ~= k then
    change(tk, { k = k, note = tk.note or "" })
  end
end
local function next_tab(d)
  for i, t in ipairs(grid.tabs or {}) do
    if t.num == tab then
      local n = grid.tabs[i + d]
      if n then tab, sel, sx, sy = n.num, nil, 0, 0 build_grid() end
      return
    end
  end
end

local function grid_key(c, u)
  if edit then
    if c == 27 then edit = nil elseif c == 13 or c == 9 then commit_edit() else text_key(edit, c, u) end
  elseif c == 32 then listen() end                       -- play / stop, like everywhere in REAPER
end

local function draw_grid(top)
  -- toolbar, on as many lines as needed
  local x, y = 8, top + 6
  local _, cell = find_sel()
  local cur = cell and cell.tk
  local function place(w)
    if x + w > gfx.w - 8 and x > 8 then x, y = 8, y + 30 end
    x = x + w + 6
    return x - w - 6, y, w, 26
  end
  local rejected = {}
  for _, tk in ipairs(takes) do if tk.state == "X" then rejected[#rejected + 1] = tk end end
  local todo                                             -- done after the drawing
  gfx.set(0.1, 0.1, 0.11)
  local bx, by, bw, bh
  if top == 0 then                            -- else the form has these buttons
    bx, by, bw, bh = place(68)
    if button("KEEP", bx, by, bw, bh, 0.18, 0.55, 0.31) then todo = function() set_state(cur, "K") end end
    bx, by, bw, bh = place(76)
    if button("REJECT", bx, by, bw, bh, 0.72, 0.42, 0.12) then todo = function() set_state(cur, "X") end end
    bx, by, bw, bh = place(80)
    if cur and sure_button("del" .. cur.uid, "DELETE", "SURE ?", bx, by, bw, bh, 0.75, 0.2, 0.2) then
      todo = function() unqueue(cur) change(cur, { k = "D", note = "" }) end
    elseif not cur then button("DELETE", bx, by, bw, bh, 0.27, 0.27, 0.3) end
    bx, by, bw, bh = place(84)
    if button(r.GetPlayState() ~= 0 and "STOP" or "LISTEN", bx, by, bw, bh, 0.27, 0.27, 0.3) then
      todo = function() listen(cur, cell and cell.s) end
    end
  end
  bx, by, bw, bh = place(100)
  if button("POPUP: " .. (FORM == 2 and "ON" or "OFF"), bx, by, bw, bh, 0.27, 0.27, 0.3) then
    FORM = FORM == 2 and 0 or 2
    r.SetExtState(SECTION, "cfg", tostring(FORM), true)
  end
  if #rejected > 0 then
    bx, by, bw, bh = place(180)
    if sure_button("all", "DELETE REJECTED (" .. #rejected .. ")", "SURE ? NO UNDO", bx, by, bw, bh, 0.6, 0.2, 0.2) then
      todo = function() for _, tk in ipairs(rejected) do unqueue(tk) change(tk, { k = "D", note = "" }) end end
    end
  end
  bx, by, bw, bh = place(58)
  if button("DOCK", bx, by, bw, bh, 0.27, dock & 1 == 1 and 0.5 or 0.27, dock & 1 == 1 and 0.85 or 0.3) then gfx.dock(dock & 1 == 1 and 0 or 1) end
  bx, by, bw, bh = place(90)
  if button("TURN OFF", bx, by, bw, bh, 0.27, 0.27, 0.3) then
    r.SetExtState(SECTION, "auto", "0", true)            -- AUTO REC does not start it again, VIEW NOTES does
    quit = true
  end

  -- song tabs
  y = y + 34
  x = 8
  local n, at = #grid.tabs, 1
  for i, t in ipairs(grid.tabs) do if t.num == tab then at = i end end
  local fit = math.max(1, math.floor((gfx.w - 76) / 130))
  local first = n > fit and math.max(1, math.min(at - fit // 2, n - fit + 1)) or 1
  if n > fit and button("<", x, y, 26, 26, 0.2, 0.2, 0.22) then todo = function() next_tab(-1) end end
  if n > fit then x = x + 30 end
  for i = first, math.min(n, first + fit - 1) do
    local t, on = grid.tabs[i], i == at
    if button(t.name, x, y, 126, 26, on and 0.27 or 0.17, on and 0.5 or 0.17, on and 0.85 or 0.19) and not on then
      todo = function() if edit then commit_edit() end tab, sel, sx, sy = t.num, nil, 0, 0 build_grid() end
    end
    x = x + 130
  end
  if n > fit and button(">", x, y, 26, 26, 0.2, 0.2, 0.22) then todo = function() next_tab(1) end end
  y = y + 30

  -- message line
  local hint
  gfx.set(1, 0.6, 0.3)
  if not prompt_off then hint = "Uncheck Preferences > Audio > Recording > Prompt to save ... on stop"
  elseif sure and r.time_precise() < sure_t then hint = "Erases the audio files, on every machine. No undo."
  elseif r.time_precise() < msg_t then hint = msg
  else
    gfx.set(0.5, 0.5, 0.53)
    hint = n == 0 and "No takes yet" or edit and "Enter = OK    Esc = cancel" or "Double click a section or a take to write a comment"
  end
  gfx.x, gfx.y = 10, y
  gfx.drawstr(hint, 4, gfx.w - 8, y + 20)
  y = y + 24

  -- cells
  local gy, ncol = y + 24, #grid.cols
  local cw = ncol > 0 and math.max(COL, (gfx.w - LAB) / ncol) or COL
  local total = 0
  for _, l in ipairs(grid.lines) do l.y = total total = total + l.h end
  local view_w, view_h = gfx.w - LAB, gfx.h - gy
  local li
  li, cell = find_sel()
  if reveal and cell then
    reveal = false
    local l = grid.lines[li]
    sy = math.min(sy, l.y); sy = math.max(sy, l.y + l.h - view_h)
    local c = cell.kind == "sec" and cell.c1 or sel.col
    sx = math.min(sx, (c - 1) * cw); sx = math.max(sx, c * cw - view_w)
  end
  sx = math.max(0, math.min(sx, ncol * cw - view_w)); sy = math.max(0, math.min(sy, total - view_h))
  local hit, hit_col, ex, ey, ew, eh
  for _, l in ipairs(grid.lines) do
    local ly = gy + l.y - sy
    if ly + l.h > gy and ly < gfx.h then
      for c = 1, ncol do
        local d = l.cells[c]
        if d and c == d.c1 then
          local cx, w, h = LAB + (d.c1 - 1) * cw - sx, (d.c2 - d.c1 + 1) * cw - 2, l.h - (l.cells and d.kind == "sec" and 3 or 1)
          if cx + w > LAB and cx < gfx.w then
            local bad, on = d.tk.state == "X", cell == d
            gfx.set(0.17, 0.17, 0.185); gfx.rect(cx, ly, w, h)
            if d.kind == "note" then
              if bad then gfx.set(0.8, 0.25, 0.25) else gfx.set(0.25, 0.65, 0.4) end
              gfx.rect(cx, ly, w, 3)
            end
            if on then gfx.set(0.27, 0.6, 1) gfx.rect(cx, ly, w, h, 0) gfx.rect(cx + 1, ly + 1, w - 2, h - 2, 0) ex, ey, ew, eh = cx, ly, w, h end
            local s
            if d.kind == "sec" then gfx.set(0.4, 0.68, 1) s = cell_text(d)
            else
              if bad then gfx.set(0.85, 0.45, 0.45) else gfx.set(0.93, 0.93, 0.95) end
              s = (d.c2 > d.c1 or #sections_of(d.tk) > 0) and d.tk.name or "#" .. d.tk.num
              if (d.tk.note or "") ~= "" then s = s .. " - " .. d.tk.note end
              for key, v in pairs(d.tk.sec) do           -- comment on a section that was renamed or removed
                local shown
                for _, sc in ipairs(sections_of(d.tk)) do if sc.key == key then shown = true end end
                if not shown then s = s .. "  (" .. key:gsub("^.*/", ""):gsub("~%d+$", "") .. ": " .. v .. ")" end
              end
            end
            gfx.x, gfx.y = math.max(cx, LAB) + 6, ly + (d.kind == "note" and 2 or 0)
            gfx.drawstr(s, 4, math.min(cx + w - 3, gfx.w), ly + h)
            if click and gfx.mouse_y >= gy and gfx.mouse_x >= LAB and over(cx, ly, w, h) then
              hit, hit_col = d, math.floor((gfx.mouse_x - LAB + sx) / cw) + 1
            end
          end
        end
      end
    end
  end
  if edit then                                           -- the cell being edited, over the others
    local _, d = find_sel()
    if d and ex and d.tk == edit.tk and d.kind == edit.kind and d.key == edit.key then
      local fx = math.max(LAB, math.min(ex, gfx.w - 260))
      local fw = math.min(math.max(ew, 260), gfx.w - fx)
      gfx.set(0.05, 0.05, 0.06); gfx.rect(fx, ey, fw, eh)
      gfx.set(0.27, 0.6, 1); gfx.rect(fx, ey, fw, eh, 0)
      gfx.set(1, 1, 1); draw_text(edit, fx, ey, fw, eh, true)
    end
  end
  -- row and column headers, over the cells
  gfx.set(0.12, 0.12, 0.13); gfx.rect(0, gy, LAB - 2, gfx.h - gy)
  for _, l in ipairs(grid.lines) do
    local ly = gy + l.y - sy
    if l.label and ly + l.h > gy and ly < gfx.h then
      gfx.set(0.55, 0.55, 0.58); gfx.x, gfx.y = 0, ly
      gfx.drawstr(l.label, 1 | 4, LAB - 2, ly + l.h)
    end
  end
  gfx.set(0.12, 0.12, 0.13); gfx.rect(0, y, gfx.w, 23)
  local pos = playing and r.GetPlayPosition()
  for c, g in ipairs(grid.cols) do
    local cx = LAB + (c - 1) * cw - sx
    if cx + cw > LAB and cx < gfx.w then
      local here = pos and g.s and pos >= g.s and pos < g.e
      if here then gfx.set(0.2, 0.42, 0.3) else gfx.set(0.2, 0.24, 0.3) end
      local hx = math.max(cx, LAB)
      gfx.rect(hx, y, cx + cw - 2 - hx, 22)
      gfx.set(0.85, 0.88, 0.95); gfx.x, gfx.y = hx + 6, y
      gfx.drawstr(g.name, 4, math.min(cx + cw - 4, gfx.w), y + 22)
    end
  end
  gfx.set(0.12, 0.12, 0.13); gfx.rect(0, y, LAB - 2, 23)
  gfx.set(0.45, 0.45, 0.48); gfx.x, gfx.y = 0, y
  gfx.drawstr("Lane", 1 | 4, LAB - 2, y + 22)

  if click and gfx.mouse_y >= gy then
    click = false
    if edit then commit_edit() end
    if hit then
      select_cell(hit, hit_col)
      local id = hit.tk.uid .. hit.kind .. (hit.key or "")
      if last_cell == id and r.time_precise() - last_cell_t < 0.4 then start_edit(hit) end
      last_cell, last_cell_t = id, r.time_precise()
    end
  end
  if todo then
    if edit then commit_edit() end
    todo()
  end
end

-- ---- Window ------------------------------------------------------------------------------
local function window()
  local want = list_open and "G" or #queue > 0 and "F" or ""
  if open and want ~= shape then                         -- closed first, opened again at the next turn
    save_pos()
    gfx.quit()
    open, shape = false, ""
    if want == "" then r.SetCursorContext(1, nil) end    -- keyboard back to REAPER
    return
  end
  if want == "" then update_form(nil) return end
  local top = queue[1] and form_height(queue[1]) or 0
  if not open then
    local x, y = r.GetExtState(SECTION, want == "G" and "gpos" or "pos"):match("^(%-?%d+),(%-?%d+)$")
    local gw, gh = r.GetExtState(SECTION, "size"):match("^(%d+),(%d+)$")
    gw, gh = math.max(420, tonumber(gw) or GRID_W), math.max(240, tonumber(gh) or GRID_H)
    gfx.init("Take Notes", want == "G" and gw or FORM_W, top + (want == "G" and gh or 0), want == "G" and dock or 0,
      tonumber(x) or 200, tonumber(y) or 200)
    gfx.setfont(1, "Arial", 16)
    open, shape, shape_t, size_h, last_cap = true, want, r.time_precise(), top, 1
  else
    local d = gfx.dock(-1)
    if want == "G" and d ~= dock then dock = d r.SetExtState(SECTION, "dock", tostring(d), true) end
    if d & 1 == 0 and r.time_precise() - shape_t > 0.5 then
      if top ~= size_h then                              -- one more comment, or no form any more
        gfx.init("", gfx.w, want == "G" and gfx.h - size_h + top or top)       -- empty name = resize
        size_h, shape_t = top, r.time_precise()
      elseif want == "G" then                            -- resized by hand
        local size = math.floor(gfx.w) .. "," .. math.floor(gfx.h - top)
        if size ~= r.GetExtState(SECTION, "size") and gfx.w > 100 then r.SetExtState(SECTION, "size", size, true) end
      end
    end
  end

  if list_open then
    local seen = takes_t
    read_takes()
    if last_take then                                    -- new take: its tab, its cell
      if by_id[last_take.uid] and not edit then
        local p = last_take.places and last_take.places[1]
        tab = p and p.song.num or 0
        sel, reveal = { uid = last_take.uid, kind = "note", col = p and p.cols[1] or 1 }, true
      end
      last_take = nil
      build_grid()
    elseif seen ~= takes_t or not grid.tabs then build_grid() end
  end
  local tk = queue[1]
  update_form(tk)

  for _ = 1, 50 do
    local c, u = gfx.getchar(0, 1)
    u = u or 0
    if c == -1 then                                      -- window closed: the script goes on
      if edit then commit_edit() end
      open, shape = false, ""
      if list_open then list_open = false return end     -- grid closed: a waiting form stays
      while #queue > 0 do form_key(queue[1], 27, 0) end
      return
    end
    if c == 0 and u == 0 then break end
    if tk and not edit then
      form_key(tk, c, u)
      if queue[1] ~= tk then return end
    elseif list_open then
      grid_key(c, u)
      if wake then read_takes() build_grid() end
    end
  end

  click = gfx.mouse_cap & 1 == 1 and last_cap & 1 == 0
  last_cap = gfx.mouse_cap
  local v, h = gfx.mouse_wheel or 0, gfx.mouse_hwheel or 0
  if gfx.mouse_cap & 8 ~= 0 then h, v = h - v, 0 end     -- Shift + wheel = sideways
  sy, sx = sy - v * 0.4, sx + h * 0.4
  gfx.mouse_wheel, gfx.mouse_hwheel = 0, 0
  gfx.set(0.12, 0.12, 0.13); gfx.rect(0, 0, gfx.w, gfx.h)
  if tk and queue[1] ~= tk then tk = nil end
  if list_open then draw_grid(tk and form_height(tk) or 0) end
  if tk and queue[1] == tk then
    gfx.set(0.094, 0.094, 0.102); gfx.rect(0, 0, gfx.w, form_height(tk))
    draw_form(tk)
  end
  gfx.update()
end

-- ---- Main loop ------------------------------------------------------------------------
local alive_t = 0
local function step()
  local rec = (r.GetPlayState() & 4) == 4
  if rec and not recording then
    if stop_t then cancel_take() stop_t = nil end
    recording, rec_t = true, r.time_precise()
    play_from = r.GetPlayPosition()
    start_take()
  elseif recording and not rec then
    recording, stop_t = false, r.time_precise()
  end

  if stop_t then
    local list = new_takes()
    if #list > 0 then
      stop_t = nil
      finish_take(list)
      remember()
    elseif r.time_precise() - stop_t > WAIT then
      stop_t = nil
      cancel_take()
      remember()
    end
  elseif not rec then
    while #erase_later > 0 do erase(table.remove(erase_later, 1)) end
    if project ~= r.EnumProjects(-1) or version ~= r.GetProjectStateChangeCount(0) then remember() end
  end

  watch_play()
  exchange()
  empty_trash()
  if r.GetExtState(SECTION, "list") ~= "" then           -- VIEW NOTES button of Network Sync
    r.SetExtState(SECTION, "list", "", false)
    if edit then commit_edit() end
    list_open = not list_open
  end
  if by_ns and r.GetExtState(SECTION, "quit") ~= "" and #queue == 0 and not recording and not stop_t then
    if edit then commit_edit() end
    quit = true                                          -- AUTO REC is off, or Network Sync was closed
  end
  if r.time_precise() > alive_t then
    alive_t = r.time_precise() + 1
    r.SetExtState(SECTION, "alive", string.format("%.3f", r.time_precise()), false)
  end
  window()
end

local function stop()
  restore_prompt()
  r.SetExtState(SECTION, "alive", "", false)
  if r.set_action_options then r.set_action_options(8) end
end

local function main()
  local ok, err = xpcall(step, debug.traceback)
  if not ok then                                         -- never leave the prompt off after an error
    restore_prompt()
    r.ShowConsoleMsg("Take Notes stopped: " .. tostring(err) .. "\n")
  elseif not quit then
    r.defer(main)
  end
end

if r.set_action_options then r.set_action_options(1 | 4) end    -- run again = stop, toolbar button lit
r.atexit(stop)
disable_prompt()
r.SetExtState(NS, "note_in", "", false)
r.SetExtState(SECTION, "list", "", false)
remember()
main()
