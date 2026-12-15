-- @description Harmony Bridge - writes the chords of the Harmony JSFX into REAPER (insert, drag and drop onto tracks)
-- @author Todoroki
-- @version 1.0
-- @changelog
--   - First version: INSERT buttons of Harmony (edit cursor), drag and drop of chords, progressions,
--     sketches and history onto tracks
-- @provides
--   [main] .
--   Todoroki_Harmony README.md
-- @about
--   # Harmony Bridge
--
--   A JSFX cannot write MIDI items. This action runs in the background (its toolbar button lights up)
--   and writes what Harmony sends it:
--
--   - **INSERT** (Harmony): at the edit cursor, into the MIDI item open in the MIDI editor; otherwise a new
--     MIDI item on the selected track. The edit cursor moves to the end, so the next INSERT follows.
--   - **Drag and drop**: drag a chord, a progression, a sketch or a history entry out of Harmony's window and
--     release it over a track: the chords are written where you release (snapped to the grid when snapping
--     is on), into the MIDI item under the mouse or into a new item.
--
--   Run it once per session (or add it to your startup actions). Run it again to stop it.

local NS = "TodorokiRain"   -- gmem namespace shared with the Rain / Harmony JSFX
local HB = 100000           -- Harmony's mailbox in gmem

reaper.gmem_attach(NS)

local function setToggle(on)
  local _, _, sec, cmd = reaper.get_action_context()
  reaper.SetToggleCommandState(sec, cmd, on and 1 or 0)
  reaper.RefreshToolbar2(sec, cmd)
end

-- chords sent by Harmony: { { beats, { {pitch, chan, vel}, ... } }, ... }
local function readChords()
  local n = math.floor(reaper.gmem_read(HB + 2))
  local list, w = {}, HB + 10
  for _ = 1, math.min(n, 64) do
    local beats = reaper.gmem_read(w)
    local cnt = math.floor(reaper.gmem_read(w + 1))
    local notes = {}
    for k = 0, cnt - 1 do
      notes[#notes + 1] = {
        pitch = math.floor(reaper.gmem_read(w + 2 + k * 3)),
        chan = math.floor(reaper.gmem_read(w + 3 + k * 3)),
        vel = math.floor(reaper.gmem_read(w + 4 + k * 3)),
      }
    end
    list[#list + 1] = { beats = (beats > 0) and beats or 4, notes = notes }
    w = w + 2 + cnt * 3
  end
  return list
end

local function totalBeats(chords)
  local b = 0
  for _, c in ipairs(chords) do b = b + c.beats end
  return b
end

-- writes the chords into take from project time pos; the item grows when needed
local function writeChords(take, item, pos, chords)
  local qn0 = reaper.TimeMap2_timeToQN(0, pos)
  local qn = qn0
  for _, c in ipairs(chords) do
    local s = reaper.MIDI_GetPPQPosFromProjQN(take, qn)
    local e = reaper.MIDI_GetPPQPosFromProjQN(take, qn + c.beats)
    for _, nt in ipairs(c.notes) do
      if nt.pitch >= 0 and nt.pitch <= 127 then
        reaper.MIDI_InsertNote(take, true, false, s, e, math.max(0, math.min(15, nt.chan)), nt.pitch,
          math.max(1, math.min(127, nt.vel)), true)
      end
    end
    qn = qn + c.beats
  end
  reaper.MIDI_Sort(take)
  local endTime = reaper.TimeMap2_QNToTime(0, qn)
  local itemStart = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
  local itemEnd = itemStart + reaper.GetMediaItemInfo_Value(item, "D_LENGTH")
  if endTime > itemEnd + 1e-9 then
    reaper.MIDI_SetItemExtents(item, reaper.TimeMap2_timeToQN(0, itemStart), qn)
  end
  reaper.UpdateItemInProject(item)
  return endTime
end

local function newItem(track, pos, chords)
  local endTime = reaper.TimeMap2_QNToTime(0, reaper.TimeMap2_timeToQN(0, pos) + totalBeats(chords))
  local item = reaper.CreateNewMIDIItemInProj(track, pos, endTime, false)
  if not item then return nil end
  return item, reaper.GetActiveTake(item)
end

-- INSERT: the MIDI editor's take at the edit cursor, otherwise a new item on the selected track
local function insertAtCursor(chords)
  local pos = reaper.GetCursorPosition()
  local take, item
  local ed = reaper.MIDIEditor_GetActive()
  if ed then
    take = reaper.MIDIEditor_GetTake(ed)
    if take and reaper.ValidatePtr(take, "MediaItem_Take*") and reaper.TakeIsMIDI(take) then
      item = reaper.GetMediaItemTake_Item(take)
    else take = nil end
  end
  if not take then
    local track = reaper.GetSelectedTrack(0, 0)
    if not track then return -1 end
    item, take = newItem(track, pos, chords)
    if not take then return -1 end
  end
  local endTime = writeChords(take, item, pos, chords)
  reaper.SetEditCurPos(endTime, false, false)
  return #chords
end

-- DROP: the track under the mouse, at the mouse (40513: move edit cursor to mouse cursor, snapped)
local function dropAtMouse(chords)
  local x, y = reaper.GetMousePosition()
  local track, info = reaper.GetThingFromPoint(x, y)
  info = info or ""
  -- only over the arrange view or a track panel (not the mixer, an FX window...)
  if not (info:find("^arrange") or info:find("^tcp")) then return -2 end
  if not track then track = reaper.GetTrackFromPoint(x, y) end
  if not track then return -2 end
  local keepCursor = reaper.GetCursorPosition()
  if info and info:find("^arrange") then reaper.Main_OnCommand(40513, 0) end
  local pos = reaper.GetCursorPosition()
  local item, take
  local under = reaper.GetItemFromPoint(x, y, false)
  if under and reaper.GetMediaItem_Track(under) == track then
    local t = reaper.GetActiveTake(under)
    if t and reaper.TakeIsMIDI(t) then item, take = under, t end
  end
  if not take then
    item, take = newItem(track, pos, chords)
    if not take then return -2 end
  end
  writeChords(take, item, pos, chords)
  if not (info and info:find("^arrange")) then reaper.SetEditCurPos(keepCursor, false, false) end
  reaper.SetOnlyTrackSelected(track)
  return #chords
end

local lastSeq = reaper.gmem_read(HB + 0)
local beat = 0
local doneDropSeq = -1

local function loop()
  beat = beat + 1
  reaper.gmem_write(HB + 4, beat)              -- heartbeat: Harmony shows "Bridge running"
  local seq = reaper.gmem_read(HB + 0)
  local kind = math.floor(reaper.gmem_read(HB + 1))
  local res = nil
  if seq ~= lastSeq and kind == 1 then
    lastSeq = seq
    reaper.Undo_BeginBlock()
    res = insertAtCursor(readChords())
    reaper.Undo_EndBlock("Harmony: insert chords", -1)
  elseif kind == 2 and reaper.gmem_read(HB + 3) == 2 and doneDropSeq ~= seq then
    doneDropSeq = seq; lastSeq = seq
    reaper.gmem_write(HB + 3, 0)
    reaper.Undo_BeginBlock()
    res = dropAtMouse(readChords())
    reaper.Undo_EndBlock("Harmony: drop chords", -1)
  elseif seq ~= lastSeq and kind == 2 then
    lastSeq = seq                              -- a drag is ready: wait for the drop
  end
  if res then
    reaper.gmem_write(HB + 6, res)
    reaper.gmem_write(HB + 5, reaper.gmem_read(HB + 5) + 1)
    reaper.UpdateArrange()
  end
  reaper.defer(loop)
end

setToggle(true)
reaper.atexit(function() setToggle(false); reaper.gmem_write(HB + 4, 0) end)
loop()
