-- @description Todoroki Fullscreen - the FULL button of Harmony (Rain, Pendulum, Orbit) covers the whole screen
-- @author Todoroki
-- @version 1.0
-- @changelog
--   - First version: FULL makes the floating FX window borderless over the whole monitor (no REAPER
--     title bar, no FX window header); EXIT / Esc puts it back as it was
-- @about
--   # Todoroki Fullscreen
--
--   For the RAIN, PENDULUM and ORBIT tabs of **Harmony**. Without this script, FULL fills the FX window only. With it running, FULL also turns the floating
--   FX window into a borderless window over the whole monitor it is on (16:9 or any size), hiding the
--   title bar and the preset bar of REAPER's FX window. EXIT (or Esc in Harmony) restores the window.
--
--   Needs the js_ReaScriptAPI extension (ReaPack). Works with the FX window floating (if the FX is
--   only in an FX chain, the script floats it). Run it once per session (or add it to your startup
--   actions). Run it again to stop it.

local NS = "TodorokiRain"   -- gmem namespace shared with the Todoroki JSFX
local REQ = 200000          -- +0 request counter, +1 full (1) / normal (0)

if not reaper.JS_Window_SetStyle then
  reaper.MB("Todoroki Fullscreen needs the js_ReaScriptAPI extension.\n\nExtensions > ReaPack > Browse packages: js_ReaScriptAPI, install, restart REAPER.", "Todoroki Fullscreen", 0)
  return
end

reaper.gmem_attach(NS)

local function setToggle(on)
  local _, _, sec, cmd = reaper.get_action_context()
  reaper.SetToggleCommandState(sec, cmd, on and 1 or 0)
  reaper.RefreshToolbar2(sec, cmd)
end

local function list(str)
  local t = {}
  for a in (str or ""):gmatch("[^,]+") do
    local h = reaper.JS_Window_HandleFromAddress(tonumber(a))
    if h then t[#t + 1] = h end
  end
  return t
end

-- the top-level window that contains w
local function topOf(w)
  local main = reaper.GetMainHwnd()
  local last = w
  while w and w ~= main do
    last = w
    w = reaper.JS_Window_GetParent(w)
  end
  return last
end

-- the floating window of a Todoroki FX: the one in front if any, else the first found;
-- when none floats, the first Todoroki FX of the selected track (else of any track) is floated
local function findWindow()
  local fg = reaper.JS_Window_GetForeground()
  local fgTop = fg and topOf(fg)
  local first, firstFx = nil, nil
  local nTr = reaper.CountTracks(0)
  for t = -1, nTr - 1 do
    local tr = t < 0 and reaper.GetMasterTrack(0) or reaper.GetTrack(0, t)
    for fx = 0, reaper.TrackFX_GetCount(tr) - 1 do
      local _, name = reaper.TrackFX_GetFXName(tr, fx, "")
      local _, ident = reaper.TrackFX_GetNamedConfigParm(tr, fx, "fx_ident")
      local kind = name:match("^JS: (%a+) %-")
      if (ident or ""):find("Todoroki") or kind == "Harmony" or kind == "Rain" or kind == "Pendulum" or kind == "Orbit" then
        local h = reaper.TrackFX_GetFloatingWindow(tr, fx)
        if h then
          if fgTop and h == fgTop then return h end
          first = first or h
        else
          local sel = reaper.IsTrackSelected(tr)
          if not firstFx or (sel and not firstFx.sel) then firstFx = { tr = tr, fx = fx, sel = sel } end
        end
      end
    end
  end
  if first then return first end
  if firstFx then
    reaper.TrackFX_Show(firstFx.tr, firstFx.fx, 3)
    return reaper.TrackFX_GetFloatingWindow(firstFx.tr, firstFx.fx)
  end
  return nil
end

local saved = nil   -- { hwnd, style, l, t, r, b, ui, hidden = {...} }

-- the JSFX drawing area: the biggest child of the FX window
local function biggestChild(hwnd)
  local _, str = reaper.JS_Window_ListAllChild(hwnd)
  local best, area = nil, 0
  for _, c in ipairs(list(str)) do
    if reaper.JS_Window_GetParent(c) == hwnd then
      local ok, l, t, r, b = reaper.JS_Window_GetRect(c)
      local a = ok and math.abs((r - l) * (b - t)) or 0
      if a > area then best, area = c, a end
    end
  end
  return best
end

local function enforce()
  if not saved then return end
  local h = saved.hwnd
  if not reaper.JS_Window_IsWindow(h) then saved = nil; return end
  local W, H = saved.mr - saved.ml, saved.mb - saved.mt
  local ok, l, t, r, b = reaper.JS_Window_GetRect(h)
  if ok and (l ~= saved.ml or t ~= saved.mt or r - l ~= W or b - t ~= H) then
    reaper.JS_Window_SetPosition(h, saved.ml, saved.mt, W, H)
  end
  -- the drawing area over the whole window, REAPER's FX header hidden
  if saved.ui and reaper.JS_Window_IsWindow(saved.ui) then
    local _, str = reaper.JS_Window_ListAllChild(h)
    for _, c in ipairs(list(str)) do
      if c ~= saved.ui and reaper.JS_Window_GetParent(c) == h and reaper.JS_Window_IsVisible(c) then
        reaper.JS_Window_Show(c, "HIDE"); saved.hidden[#saved.hidden + 1] = c
      end
    end
    local _, cl, ct, cr, cb = reaper.JS_Window_GetClientRect(saved.ui)
    local _, pl, pt = reaper.JS_Window_GetClientRect(h)
    if cl ~= pl or ct ~= pt or cr - cl ~= W or cb - ct ~= H then
      reaper.JS_Window_SetPosition(saved.ui, 0, 0, W, H)
    end
  end
end

local function goFull()
  if saved then return end
  local h = findWindow()
  if not h then return end
  local ok, l, t, r, b = reaper.JS_Window_GetRect(h)
  if not ok then return end
  local ml, mt, mr, mb = reaper.JS_Window_GetViewportFromRect(l, t, r, b, false)
  saved = { hwnd = h, style = reaper.JS_Window_GetLong(h, "STYLE"), l = l, t = t, r = r, b = b,
            ml = ml, mt = mt, mr = mr, mb = mb, hidden = {} }
  saved.ui = biggestChild(h)
  reaper.JS_Window_SetStyle(h, "POPUP|VISIBLE")
  reaper.JS_Window_SetZOrder(h, "TOPMOST")
  reaper.JS_Window_SetPosition(h, ml, mt, mr - ml, mb - mt)
  reaper.JS_Window_SetFocus(h)
  enforce()
end

local function goBack()
  if not saved then return end
  local s = saved; saved = nil
  if not reaper.JS_Window_IsWindow(s.hwnd) then return end
  for _, c in ipairs(s.hidden) do if reaper.JS_Window_IsWindow(c) then reaper.JS_Window_Show(c, "SHOW") end end
  reaper.JS_Window_SetLong(s.hwnd, "STYLE", s.style)
  reaper.JS_Window_SetZOrder(s.hwnd, "NOTOPMOST")
  reaper.JS_Window_SetPosition(s.hwnd, s.l, s.t, s.r - s.l, s.b - s.t)
  -- nudge REAPER to lay the FX window out again
  reaper.JS_Window_SetPosition(s.hwnd, s.l, s.t, s.r - s.l + 1, s.b - s.t)
  reaper.JS_Window_SetPosition(s.hwnd, s.l, s.t, s.r - s.l, s.b - s.t)
end

local last = reaper.gmem_read(REQ)

local function loop()
  local n = reaper.gmem_read(REQ)
  if n ~= last then
    last = n
    if reaper.gmem_read(REQ + 1) >= 0.5 then goFull() else goBack() end
  end
  enforce()
  reaper.defer(loop)
end

setToggle(true)
reaper.atexit(function() goBack(); setToggle(false) end)
loop()
