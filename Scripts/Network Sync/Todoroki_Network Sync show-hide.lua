-- @noindex
-- Todoroki Network Sync: hides the window, or brings it back on the screen. The sync keeps running.

local alive = tonumber(reaper.GetExtState("TodorokiNetworkSync", "alive")) or -1
local age = reaper.time_precise() - alive
if alive < 0 or age < 0 or age > 5 then
  reaper.MB("Network Sync is not running (version 0.15 or later is needed).", "Network Sync", 0)
else
  reaper.SetExtState("TodorokiNetworkSync", "show", "1", false)
end
reaper.defer(function() end)   -- no undo point
