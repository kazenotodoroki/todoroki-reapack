-- @description Rain Import - open a .rain (Chorder) or a ChordMachineGun progression in the Rain tab of Harmony
-- @author Todoroki
-- @version 1.5
-- @changelog
--   - Rain now lives in Harmony only: adds Harmony (not the old Rain plugin) when the track has neither
--   - Lines: "ignore impacts" percentage (8th number of a "line")
--   - Extra sources ("src" lines of a .rain): place, rhythm, density, notes, channel
--   - Rain's notes come from one choice (Scale, Play, Progression, Sequence): imports set Progression,
--     older .rain files are converted
--   - Also imports into Harmony (Rain tab), the track's first Rain or Harmony is used
--   - First version: .rain files exported by Chorder (Android), ChordMachineGun 2 sketch slots,
--     key of ChordMachineGun 2 or 1, adds Rain to the selected track when it is missing
-- @provides
--   [main] .
-- @about
--   # Rain Import
--
--   Companion action of the **Harmony** JSFX (RAIN tab).
--   Opens a menu at the mouse:
--
--   - **Open a .rain file**: a Rain exported from the Chorder Android app (lines, settings,
--     progression, sequence). Offers to set the project tempo to the Rain's tempo.
--   - **ChordMachineGun 2 sketch A…G**: the chords of a sketch slot become Rain's progression,
--     with the key of ChordMachineGun 2.
--   - **ChordMachineGun 2 / 1: key only**.
--
--   Works on the first Harmony of the selected track (or an old Rain plugin still on it); adds Harmony
--   when the track has neither. The import goes to the RAIN tab (the key is Harmony's key).

local SECTION = "Todoroki_Rain"

-- same order as the sliders of the JSFX and the keys of the .rain file
local KEYS = { "fall", "gen", "rate", "density", "intensity", "human", "emit", "center", "width", "lforate", "lfoshape", "lanes", "jitter", "loss", "bounce", "split", "spread", "gens", "life", "walls", "mode", "pick", "tonic", "scale", "octave", "range", "quant", "qdiv", "gate", "vmin", "vmax", "spawnnote", "groundnote", "chan", "midiin", "inlow", "inhigh", "thru", "snap", "prog", "freerun", "live" }
local KEY_INDEX = {}
for i, k in ipairs(KEYS) do KEY_INDEX[k] = i - 1 end
local IMPORT_PARAM = 42 -- slider43
local SKIP = -1e9

local NOTE_SHARP = { "C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B" }

-- ChordMachineGun chord codes -> intervals / display
local CHORDS = {
  major = { { 0, 4, 7 }, "" }, minor = { { 0, 3, 7 }, "m" }, power = { { 0, 7 }, "5" },
  sus2 = { { 0, 2, 7 }, "sus2" }, sus4 = { { 0, 5, 7 }, "sus4" }, dim = { { 0, 3, 6 }, "dim" },
  aug = { { 0, 4, 8 }, "aug" }, maj6 = { { 0, 4, 7, 9 }, "6" }, min6 = { { 0, 3, 7, 9 }, "m6" },
  ["7"] = { { 0, 4, 7, 10 }, "7" }, maj7 = { { 0, 4, 7, 11 }, "maj7" }, min7 = { { 0, 3, 7, 10 }, "m7" },
  flat5 = { { 0, 6 }, "5-" }, m7b5 = { { 0, 3, 6, 10 }, "m7b5" }, dim7 = { { 0, 3, 6, 9 }, "dim7" },
  add9 = { { 0, 4, 7, 14 }, "add9" }, ["7sus4"] = { { 0, 5, 7, 10 }, "7sus4" }, ["9"] = { { 0, 4, 7, 10, 14 }, "9" },
  m9 = { { 0, 3, 7, 10, 14 }, "m9" }, maj9 = { { 0, 4, 7, 11, 14 }, "maj9" },
}

local function msg(text) reaper.MB(text, "Rain", 0) end

------------------------------------------------------------------------------
-- target: the Rain of the selected track
------------------------------------------------------------------------------

local function isRain(track, fx)
  local _, name = reaper.TrackFX_GetFXName(track, fx, "")
  return name:find("Rain %- drops") ~= nil or name:find("Todoroki Rain") ~= nil
      or name:find("Harmony %- chords by degree") ~= nil or name:find("Todoroki Harmony") ~= nil
end

local function findOrAddRain()
  local track = reaper.GetSelectedTrack(0, 0)
  if not track then msg("Select the track that holds Harmony (or the track that should get it)."); return end
  for fx = 0, reaper.TrackFX_GetCount(track) - 1 do
    if isRain(track, fx) then return track, fx end
  end
  local names = {
    "JS:Harmony - chords by degree, voicing, MIDI channels per voice, Rain",
    "Harmony - chords by degree, voicing, MIDI channels per voice, Rain",
    "JS:Todoroki Harmony.jsfx",
    "JS:Todoroki/Todoroki Harmony.jsfx",
    "JS:Todoroki/FX/Todoroki Harmony.jsfx",
  }
  for _, n in ipairs(names) do
    local fx = reaper.TrackFX_AddByName(track, n, false, -1)
    if fx >= 0 and isRain(track, fx) then return track, fx end
    if fx >= 0 then reaper.TrackFX_Delete(track, fx) end
  end
  msg("Harmony is not on the selected track and could not be added.\nInstall the \"Harmony\" JSFX with ReaPack, add it to the track, then run this action again.")
end

------------------------------------------------------------------------------
-- gmem transfer, then a new value on the hidden "Import" slider wakes the JSFX up
------------------------------------------------------------------------------

local function clearTransfer()
  for i = 1, #KEYS do reaper.gmem_write(i, SKIP) end
  reaper.gmem_write(100, -1)
  reaper.gmem_write(1000, -1)
  reaper.gmem_write(2000, -1)
  reaper.gmem_write(4100, -1)
  for i = 0, 63 do reaper.gmem_write(4200 + i, 0) end
  reaper.gmem_write(3999, 0)
end

local function writeString(at, s, maxLen)
  s = s or ""
  local n = math.min(#s, maxLen)
  reaper.gmem_write(at, n)
  for k = 1, n do reaper.gmem_write(at + k, s:byte(k)) end
end

local function writeChords(chords)
  local n = math.min(#chords, 64)
  reaper.gmem_write(1000, n)
  for k = 1, n do
    local c = chords[k]
    local base = 1001 + (k - 1) * 20
    reaper.gmem_write(base, c.pc % 12)
    reaper.gmem_write(base + 1, c.beats)
    local m = math.min(#c.ints, 16)
    reaper.gmem_write(base + 2, m)
    for i = 1, 17 do reaper.gmem_write(base + 2 + i, c.ints[i] or 0) end
    writeString(2400 + (k - 1) * 24, c.name, 23)
  end
end

local function trigger(track, fx)
  local cur = reaper.TrackFX_GetParam(track, fx, IMPORT_PARAM)
  local nextValue = (math.floor(cur + 0.5) + 1) % 1000000
  reaper.TrackFX_SetParam(track, fx, IMPORT_PARAM, nextValue)
end

------------------------------------------------------------------------------
-- .rain file
------------------------------------------------------------------------------

local function parseRain(text)
  if not text:find("RAIN") then return nil end
  local doc = { params = {}, lines = {}, chords = {}, seq = {}, sources = {}, name = "Rain" }
  for raw in (text .. "\n"):gmatch("([^\r\n]*)\r?\n") do
    local line = raw:match("^%s*(.-)%s*$")
    if line ~= "" and line:sub(1, 1) ~= "#" then
      local key, rest = line:match("^(%S+)%s*(.*)$")
      if key == "name" then
        doc.name = rest ~= "" and rest or "Rain"
      elseif key == "bpm" then
        doc.bpm = tonumber(rest)
      elseif key == "line" then
        local v = {}
        for w in rest:gmatch("%S+") do v[#v + 1] = tonumber(w) or 0 end
        if #v >= 7 and #doc.lines < 64 then doc.lines[#doc.lines + 1] = v end
      elseif key == "chord" then
        local pc, beats, ints, name = rest:match("^(%S+)%s+(%S+)%s+(%S+)%s*(.*)$")
        if pc then
          local list = {}
          for w in ints:gmatch("[^,]+") do list[#list + 1] = tonumber(w) end
          if #list == 0 then list = { 0, 4, 7 } end
          doc.chords[#doc.chords + 1] = { pc = (tonumber(pc) or 0) % 12, beats = tonumber(beats) or 4, ints = list, name = name }
        end
      elseif key == "src" then
        -- extra source: x y width rate density mode octave range pick note chan mute point intensity
        local v = {}
        for w in rest:gmatch("%S+") do v[#v + 1] = tonumber(w) or 0 end
        if #v >= 14 and #doc.sources < 5 then doc.sources[#doc.sources + 1] = v end
      elseif key == "seq" then
        for w in rest:gmatch("%S+") do
          local n = tonumber(w)
          if n and #doc.seq < 64 then doc.seq[#doc.seq + 1] = math.max(0, math.min(127, math.floor(n))) end
        end
      elseif KEY_INDEX[key] and tonumber(rest) then
        doc.params[KEY_INDEX[key]] = tonumber(rest)
      end
    end
  end
  -- RAIN 1 (older files): Chord mode + "prog" / "live" switches -> one choice
  local ver = tonumber(text:match("RAIN%s+(%d+)")) or 1
  local m = doc.params[KEY_INDEX.mode]
  if ver < 2 and m then
    m = math.floor(m + 0.5)
    if m == 2 then m = 3
    elseif m == 1 then
      if doc.params[KEY_INDEX.live] == 1 then m = 1
      elseif doc.params[KEY_INDEX.prog] == 1 or #doc.chords > 0 then m = 2 end
    end
    doc.params[KEY_INDEX.mode] = m
  end
  return doc
end

local function importRainFile()
  local lastDir = reaper.GetExtState(SECTION, "dir")
  local ok, path = reaper.GetUserFileNameForRead(lastDir ~= "" and lastDir or "", "Open a Rain file", "rain")
  if not ok or path == "" then return end
  local dir = path:match("^(.*)[/\\]")
  if dir then reaper.SetExtState(SECTION, "dir", dir, true) end
  local f = io.open(path, "rb")
  if not f then msg("Cannot read " .. path); return end
  local text = f:read("*a")
  f:close()
  local doc = parseRain(text)
  if not doc then msg("This is not a Rain file."); return end

  local track, fx = findOrAddRain()
  if not track then return end
  reaper.gmem_attach("TodorokiRain")
  clearTransfer()
  reaper.gmem_write(0, 1)
  for idx, v in pairs(doc.params) do reaper.gmem_write(1 + idx, v) end
  reaper.gmem_write(100, #doc.lines)
  for k, v in ipairs(doc.lines) do
    for i = 1, 7 do reaper.gmem_write(101 + (k - 1) * 7 + (i - 1), v[i]) end
    reaper.gmem_write(4200 + (k - 1), v[8] or 0)     -- ignore impacts (%)
  end
  writeChords(doc.chords)
  reaper.gmem_write(2000, #doc.seq)
  for k, n in ipairs(doc.seq) do reaper.gmem_write(2000 + k, n) end
  writeString(3999, doc.name, 63)
  reaper.gmem_write(4100, #doc.sources)
  for k, v in ipairs(doc.sources) do
    for i = 1, 14 do reaper.gmem_write(4101 + (k - 1) * 16 + (i - 1), v[i]) end
    reaper.gmem_write(4101 + (k - 1) * 16 + 14, 0)
  end
  trigger(track, fx)

  if doc.bpm then
    local cur = reaper.Master_GetTempo()
    if math.abs(cur - doc.bpm) > 0.01 then
      local r = reaper.MB(string.format("\"%s\" was made at %.1f BPM (project: %.1f BPM).\n\nSet the project tempo to %.1f BPM?", doc.name, doc.bpm, cur, doc.bpm), "Rain", 4)
      if r == 6 then reaper.SetCurrentBPM(0, doc.bpm, true) end
    end
  end
end

------------------------------------------------------------------------------
-- ChordMachineGun
------------------------------------------------------------------------------

local function cmgKey(section)
  local okT, tonic = reaper.GetProjExtState(0, section, "scaleTonicNote")
  local okS, scale = reaper.GetProjExtState(0, section, "scaleType")
  if okT == 0 and okS == 0 then return nil end
  return math.max(0, math.min(11, (tonumber(tonic) or 1) - 1)), math.max(0, math.min(20, (tonumber(scale) or 1) - 1))
end

local function cmgSketch()
  local ok, raw = reaper.GetProjExtState(0, "com.ChordMachineGun2", "sketch")
  local slots = {}
  local k = 0
  if ok ~= 0 then
    for line in (raw .. "\n"):gmatch("([^\n]*)\n") do
      k = k + 1
      if k > 7 then break end
      local list = {}
      for pc, code in line:gmatch("(%d+):([%w]+):[^;]*;") do
        if CHORDS[code] then list[#list + 1] = { pc = tonumber(pc) % 12, code = code } end
      end
      slots[k] = list
    end
  end
  for s = 1, 7 do slots[s] = slots[s] or {} end
  return slots
end

local function beatsPerChord() return tonumber(reaper.GetExtState(SECTION, "beats")) or 4 end

local function sendKeyAndChords(tonic, scale, chords)
  local track, fx = findOrAddRain()
  if not track then return end
  reaper.gmem_attach("TodorokiRain")
  clearTransfer()
  reaper.gmem_write(0, 2)
  reaper.gmem_write(1 + KEY_INDEX.tonic, tonic)
  reaper.gmem_write(1 + KEY_INDEX.scale, scale)
  if chords then
    writeChords(chords)
    -- the notes now come from the imported progression
    reaper.gmem_write(1 + KEY_INDEX.mode, 2)
  end
  trigger(track, fx)
end

local function importSketch(slot, slots)
  local tonic, scale = cmgKey("com.ChordMachineGun2")
  tonic, scale = tonic or 0, scale or 0
  local chords = {}
  for _, c in ipairs(slots[slot]) do
    local def = CHORDS[c.code]
    local name = NOTE_SHARP[c.pc + 1] .. def[2]
    chords[#chords + 1] = { pc = c.pc, beats = beatsPerChord(), ints = def[1], name = name }
  end
  sendKeyAndChords(tonic, scale, chords)
end

------------------------------------------------------------------------------
-- menu
------------------------------------------------------------------------------

local function main()
  local slots = cmgSketch()
  local letters = { "A", "B", "C", "D", "E", "F", "G" }
  local items, actions = {}, {}
  local function add(label, fn, disabled)
    items[#items + 1] = (disabled and "#" or "") .. label
    if fn and not disabled then actions[#items] = fn end
  end
  add("Open a .rain file (Chorder)...", importRainFile)
  items[#items + 1] = ""
  add("ChordMachineGun 2 sketch → Rain progression", nil, true)
  for s = 1, 7 do
    local list = slots[s]
    local names = {}
    for i = 1, math.min(#list, 6) do names[#names + 1] = NOTE_SHARP[list[i].pc + 1] .. CHORDS[list[i].code][2] end
    local label = "Slot " .. letters[s] .. (#list > 0 and ("   " .. table.concat(names, " ") .. (#list > 6 and " ..." or "")) or "   (empty)")
    add(label, function() importSketch(s, slots) end, #list == 0)
  end
  items[#items + 1] = ""
  local bpc = beatsPerChord()
  items[#items + 1] = ">Beats per chord: " .. bpc
  for i, b in ipairs({ 1, 2, 4, 8 }) do
    add((i == 4 and "<" or "") .. b .. (b == bpc and "   ✓" or ""), function() reaper.SetExtState(SECTION, "beats", tostring(b), true) end)
  end
  items[#items + 1] = ""
  local t2, s2 = cmgKey("com.ChordMachineGun2")
  add("Key of ChordMachineGun 2" .. (t2 and ("   " .. NOTE_SHARP[t2 + 1]) or ""), function() sendKeyAndChords(t2, s2, nil) end, t2 == nil)
  local t1, s1 = cmgKey("com.ChordMachineGun")
  add("Key of ChordMachineGun 1" .. (t1 and ("   " .. NOTE_SHARP[t1 + 1]) or ""), function() sendKeyAndChords(t1, s1, nil) end, t1 == nil)

  -- gfx.showmenu numbers every entry except separators and submenu headers
  local map, n = {}, 0
  for i, it in ipairs(items) do
    if it ~= "" and it:sub(1, 1) ~= ">" then n = n + 1; map[n] = i end
  end

  gfx.init("Rain", 0, 0, 0, 0, 0)
  local x, y = reaper.GetMousePosition()
  gfx.x, gfx.y = gfx.screentoclient(x, y)
  local choice = gfx.showmenu(table.concat(items, "|"))
  gfx.quit()
  if choice <= 0 then return end
  local idx = map[choice]
  local fn = idx and actions[idx]
  if fn then
    reaper.Undo_BeginBlock()
    fn()
    reaper.Undo_EndBlock("Rain: import", -1)
  end
end

main()
