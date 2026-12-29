-- @description Select Regions to export
-- @author Todoroki
-- @version 1.0
-- @changelog
--   First version
-- @about
--   Step 4 of the sampling workflow (see Regions Creator): fills the **region render matrix**. It does not render.
--
--   A window shows one field per track. Write `1` for the tracks to export and `0` for the others, without leaving
--   an empty field. For each chosen track, every region is ticked, except those whose name starts with `#`
--   (for example `#LOOP`).
--
--   Then open *File > Render*, choose *Region render matrix* as the source and `$track$region` as the file name.
--
--   **Good to know**
--
--   - It only adds ticks. To start again, clear the matrix in REAPER first (*View > Region render matrix*).
--   - REAPER's input window is limited to 16 fields, so to 16 tracks. Track names must not contain a comma.

local track_count = reaper.CountTracks(0)
local track_names = {}
local track_selections = {}

for i = 0, track_count - 1 do
    local track = reaper.GetTrack(0, i)
    local _, track_name = reaper.GetTrackName(track)
    table.insert(track_names, track_name)
    table.insert(track_selections, false)
end

-- Gather user input for tracks to export
local retval, track_selections_str = reaper.GetUserInputs("Select Tracks to Export", track_count, table.concat(track_names, ","), "")
if retval then
    local selections = {}
    for selection in string.gmatch(track_selections_str, "([^,]+)") do
        table.insert(selections, selection == "1")
    end

    track_selections = selections

    -- Select regions based on user input
    for i, selected in ipairs(track_selections) do
        if selected then
            local track = reaper.GetTrack(0, i-1)
            local region_count = reaper.CountProjectMarkers(0)
            for j = 0, region_count - 1 do
                local retval, isrgn, pos, rgnend, name, markrgnindexnumber = reaper.EnumProjectMarkers3(0, j)
                if isrgn then
                    local startIndex = name:find("#")
                    if startIndex ~= 1 then  -- Updated the condition to check for regions starting with "/"
                    reaper.SetRegionRenderMatrix(0, markrgnindexnumber, track, 1)
                    end
                end
            end
        end
    end
end