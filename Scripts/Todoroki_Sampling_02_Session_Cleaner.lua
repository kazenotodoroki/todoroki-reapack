-- @description Session Cleaner
-- @author Todoroki
-- @version 1.0
-- @changelog
--   First version
-- @about
--   Step 2 of the sampling workflow (see Regions Creator): keeps only the samples after the recording.
--
--   Select the recorded tracks, then run it:
--
--   1. it deletes every marker and region whose name starts with `/` (`/STOP`, `/SILENCE`);
--   2. on the selected tracks, it cuts the items at the start and at the end of each remaining region;
--   3. on the selected tracks, it **deletes the items that are outside every region**.
--
--   **Warning:** save the project first. The items are removed from the project (the audio files stay on the disk).
--   Without a selected track, only the markers and regions are deleted.

-- Split items function
local function splitItemsAtPosition(position, track)
    for j = 0, reaper.CountTrackMediaItems(track)-1 do
        local item = reaper.GetTrackMediaItem(track, j)
        local itemStart = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
        local itemEnd = itemStart + reaper.GetMediaItemInfo_Value(item, "D_LENGTH")
        
        if position > itemStart and position < itemEnd then
            reaper.SplitMediaItem(item, position)
        end
    end
end

-- 1. Delete markers and regions starting with "/"
local i = 0
while i < reaper.CountProjectMarkers(0) do
    local _, isrgn, _, _, name, _ = reaper.EnumProjectMarkers(i)
    if name:sub(1,1) == "/" then
        reaper.DeleteProjectMarkerByIndex(0, i)
    else
        i = i + 1
    end
end

-- 2. Split all items at the beginning and end of each region
for i = 0, reaper.CountProjectMarkers(0)-1 do
    local _, isrgn, startPos, endPos = reaper.EnumProjectMarkers(i)
    if isrgn then
        for j = 0, reaper.CountSelectedTracks(0)-1 do
            local track = reaper.GetSelectedTrack(0, j)
            splitItemsAtPosition(startPos, track)
            splitItemsAtPosition(endPos, track)
        end
    end
end

-- 3. Delete items outside of any region
for j = 0, reaper.CountSelectedTracks(0)-1 do
    local track = reaper.GetSelectedTrack(0, j)
    local itemsToDelete = {}
    for k = 0, reaper.CountTrackMediaItems(track)-1 do
        local item = reaper.GetTrackMediaItem(track, k)
        local itemStart = reaper.GetMediaItemInfo_Value(item, "D_POSITION")
        local itemEnd = itemStart + reaper.GetMediaItemInfo_Value(item, "D_LENGTH")
        local isInRegion = false
        
        for i = 0, reaper.CountProjectMarkers(0)-1 do
            local _, isrgn, startPos, endPos = reaper.EnumProjectMarkers(i)
            if isrgn and not (itemEnd <= startPos or itemStart >= endPos) then
                isInRegion = true
                break
            end
        end
        
        if not isInRegion then
            table.insert(itemsToDelete, item)
        end
    end
    
    for _, item in ipairs(itemsToDelete) do
        reaper.DeleteTrackMediaItem(track, item)
    end
end

-- Update the graphical interface
reaper.UpdateArrange()
