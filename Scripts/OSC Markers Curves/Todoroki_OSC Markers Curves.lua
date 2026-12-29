-- @description Todoroki OSC Markers + Curves - send any OSC message from markers and automation curves, to several devices
-- @author Todoroki
-- @version 0.1
-- @changelog
--   First version
-- @about
--   # Todoroki OSC Markers + Curves
--
--   Sends OSC messages (UDP) from the REAPER timeline to one or several devices: mixing consoles,
--   lighting, video, other software. No extension needed. First version: try it with your own
--   devices before using it in a show.
--
--   ## Setup
--
--   - Run the script, then add each device with the Devices button: a name, its IP and its UDP port.
--     The first device of the list is the default one.
--   - Keep the window open: closing it stops sending. **Sending ON / OFF** pauses it without closing.
--   - Click a device in the menu to edit it, make it the default one, turn it off or remove it.
--   - The device list is saved on the computer, not in the project.
--
--   ## Markers
--
--   The marker name is the message. It is sent when playback reaches the marker.
--
--       OSC /address 1                             default device
--       OSC@lights /address 1                      a named device
--       OSC@desk,lights /address 1                 several devices
--       OSC@all /address 1                         every device
--       OSC@192.168.0.20:9000 /address 1           a raw address
--       OSC@desk /a 1 ; /b 2 ; @lights /c "text"   several messages
--
--   In the last example, the @ before an address applies to that address alone.
--
--   ## Curves
--
--   New curve creates a track with an automation envelope. The track name is the message, with a range:
--
--       OSC@desk /address {min..max}               0 % = min, 100 % = max
--       OSC@desk /address {min..max,floor}         floor is sent at 0 %
--
--   - About 30 values per second at most, only when the value changes.
--   - Every curve sends its value when playback starts or jumps.
--   - When stopped, curves send nothing unless "Curves when stopped" is on.
--   - Mute the track to stop its curve.
--   - The curve track uses a small effect, "OSC Curve", installed by the script. If REAPER does not see it the first
--     time, restart REAPER once.
--
--   ## Types
--
--   - 12 is an integer, 12.0 a float, "12" or a word a string, true / false OSC booleans.
--   - i:12, f:12 and s:12 force the type.
--   - {0..100} sends integers, {0.0..1.0} sends floats.
--
--   ## Good to know
--
--   - Jumping over markers does not fire them.
--   - Check looks for mistakes in the markers and curves. Test sends a message right away.
--   - It only sends: replies from the devices are not read.
--   - Windows: the packets are sent by a small PowerShell helper, which an antivirus may block.
--   - macOS: allow REAPER to access the local network if asked.

-- Nothing is written to the REAPER program folder: everything lives in the
-- resource folder, which updates do not replace.

local r = reaper
local TITLE   = "OSC Markers + Curves"
local SECTION = "OSC_MARKERS_CURVES"
local WINDOWS = r.GetOS():match("^Win") ~= nil
local SEP     = WINDOWS and "\\" or "/"
local RES     = r.GetResourcePath()
local DIR     = RES .. SEP .. "Data" .. SEP .. "osc_markers"
local FXDIR   = RES .. SEP .. "Effects" .. SEP .. "OSC"
local MAX_QUEUE = 4 * 1024 * 1024
local SETTLE  = 0.08   -- wait after a start/jump before reading curves

---------------------------------------------------------------- helper files

local JSFX = [[
desc:OSC Curve
options:no_meter
slider1:0<0,100,0.001>OSC value (%)

@init
0;
]]

-- The bridge reads a file and sends the UDP packets.
-- Lines: "S host port hex", "P" (alive), "N n" (next file), "Q" (quit)
-- A failed name lookup is not retried for 10 s, so that one missing device
-- cannot hold up the others.
local PERL = [[
use strict; use Socket; use Time::HiRes qw(sleep time);
my ($base) = @ARGV; my $n = 1; my %ip; my %bad; my %seen;
sub err { my $m = shift; return if $seen{$m}++; open(my $e, '>>', "$base.err"); print $e "$m\n"; close $e; }
socket(my $s, PF_INET, SOCK_DGRAM, getprotobyname('udp')) or do { err("socket: $!"); exit 1; };
setsockopt($s, SOL_SOCKET, SO_BROADCAST, pack('l', 1));
open(my $f, '<', "$base.1") or do { err("file: $!"); exit 1; };
open(my $ok, '>', "$base.ok"); close $ok;
my $last = time; my $buf = '';
while (1) {
  my $got = 0;
  while (defined(my $l = <$f>)) {
    $buf .= $l; $got = 1;
    next unless $buf =~ /\n\z/;
    my $line = $buf; $buf = ''; $line =~ s/[\r\n]+\z//;
    if ($line =~ /^S (\S+) (\d+) ([0-9a-f]+)$/) {
      my ($h, $p, $d) = ($1, $2, $3);
      if (!$ip{$h}) {
        next if $bad{$h} && time - $bad{$h} < 10;
        $ip{$h} = inet_aton($h);
        if (!$ip{$h}) { $bad{$h} = time; err("$h: unknown host"); next; }
      }
      defined(send($s, pack('H*', $d), 0, sockaddr_in($p, $ip{$h}))) or err("$h:$p: $!");
    } elsif ($line =~ /^N (\d+)$/) {
      close $f; unlink "$base.$n"; $n = $1;
      open($f, '<', "$base.$n") or do { err("file: $!"); exit 1; };
    } elsif ($line eq 'Q') {
      close $f; unlink "$base.$n", "$base.ok", "$base.err"; exit 0;
    }
  }
  if ($got) { $last = time; }
  elsif (time - $last > 60) { close $f; unlink "$base.$n", "$base.ok", "$base.err"; exit 0; }
  sleep 0.004; seek($f, 0, 1);
}
]]

local PS1 = [[
param([string]$base)
$ErrorActionPreference = 'Stop'
$n = 1; $ip = @{}; $bad = @{}; $seen = @{}
function Err($m) { if (-not $seen[$m]) { $seen[$m] = 1; [IO.File]::AppendAllText("$base.err", "$m`n") } }
function OpenQ($p) { $fs = [IO.File]::Open($p, 'Open', 'Read', 'ReadWrite, Delete'); return (New-Object IO.StreamReader($fs, [Text.Encoding]::ASCII)) }
function CleanUp() { $f.Dispose(); foreach ($x in "$base.$n", "$base.ok", "$base.err") { try { [IO.File]::Delete($x) } catch {} } }
try {
  $u = New-Object Net.Sockets.UdpClient([Net.Sockets.AddressFamily]::InterNetwork)
  $u.EnableBroadcast = $true
  $f = OpenQ "$base.1"
  [IO.File]::WriteAllText("$base.ok", '')
} catch { Err "$_"; exit 1 }
$clock = [Diagnostics.Stopwatch]::StartNew(); $buf = ''
while ($true) {
  $t = $f.ReadToEnd()
  if ($t.Length -gt 0) {
    $clock.Restart(); $buf += $t
    $end = $buf.LastIndexOf("`n")
    if ($end -ge 0) {
      $lines = $buf.Substring(0, $end).Split("`n"); $buf = $buf.Substring($end + 1)
      foreach ($line in $lines) {
        $a = $line.Trim().Split(' ')
        if ($a[0] -eq 'S') {
          try {
            $h = $a[1]
            if (-not $ip[$h]) {
              if ($bad[$h] -and ([DateTime]::UtcNow - $bad[$h]).TotalSeconds -lt 10) { continue }
              try { $ip[$h] = [Net.Dns]::GetHostAddresses($h) | Where-Object { $_.AddressFamily -eq 'InterNetwork' } | Select-Object -First 1 } catch {}
              if (-not $ip[$h]) { $bad[$h] = [DateTime]::UtcNow; throw 'unknown host' }
            }
            $x = $a[3]; $b = New-Object byte[] ($x.Length / 2)
            for ($i = 0; $i -lt $b.Length; $i++) { $b[$i] = [Convert]::ToByte($x.Substring(2 * $i, 2), 16) }
            $ep = New-Object Net.IPEndPoint($ip[$h], [int]$a[2])
            [void]$u.Send($b, $b.Length, $ep)
          } catch { Err "$($a[1]): $($_.Exception.Message)" }
        } elseif ($a[0] -eq 'N') {
          $f.Dispose(); try { [IO.File]::Delete("$base.$n") } catch {}
          $n = [int]$a[1]; $f = OpenQ "$base.$n"
        } elseif ($a[0] -eq 'Q') { CleanUp; exit 0 }
      }
    }
  } elseif ($clock.Elapsed.TotalSeconds -gt 60) { CleanUp; exit 0 }
  Start-Sleep -Milliseconds 4
}
]]

local function read_file(path)
  local f = io.open(path, "rb"); if not f then return nil end
  local s = f:read("*a"); f:close(); return s
end

local function write_if_changed(path, text)
  if read_file(path) == text then return true end
  local f = io.open(path, "wb"); if not f then return false end
  f:write(text); f:close(); return true
end

---------------------------------------------------------------- log

local log_lines = {}
local function log(text, kind)
  log_lines[#log_lines + 1] = { os.date("%H:%M:%S  ") .. text, kind }
  if #log_lines > 200 then table.remove(log_lines, 1) end
end

---------------------------------------------------------------- devices

-- { name, host, port, on } ; the first one is the default device
local devices = {}

local function valid_host(h, p)
  p = tonumber(p)
  return h and h:match("^[%w%.%-_]+$") and p and p >= 1 and p <= 65535 and p == math.floor(p)
end

for n, h, p, on in r.GetExtState(SECTION, "devices"):gmatch("([^|;]+)|([^|;]+)|(%d+)|(%d)") do
  devices[#devices + 1] = { name = n, host = h, port = math.tointeger(tonumber(p)), on = on == "1" }
end

local function find_device(name)
  for i, d in ipairs(devices) do
    if d.name:lower() == name:lower() then return d, i end
  end
end

-- "desk,lights", "all", "192.168.0.20:9000"  ->  list of devices, or nil, error
local function parse_dest(s)
  local list = {}
  for one in (s .. ","):gmatch("([^,]*),") do
    local d = find_device(one)
    local h, p = one:match("^(.+):(%d+)$")
    if one:lower() == "all" then
      for _, x in ipairs(devices) do list[#list + 1] = x end
    elseif d then list[#list + 1] = d
    elseif valid_host(h, p) then
      list[#list + 1] = { name = one, host = h, port = math.tointeger(tonumber(p)), on = true }
    else return nil, "unknown device: " .. (one == "" and "(empty)" or one) end
  end
  local seen, out = {}, {}
  for _, d in ipairs(list) do
    local k = d.host .. ":" .. d.port
    if not seen[k] then seen[k] = true; out[#out + 1] = d end
  end
  if #out == 0 then return nil, "no device yet, use the Devices button" end
  return out
end

---------------------------------------------------------------- OSC syntax

local function int_arg(n)
  if n < -2147483648 or n > 2147483647 then return nil, "integer out of range: " .. n end
  return { "i", math.tointeger(n) }
end

local NUM = "[+-]?%d+%.?%d*"

local function parse_arg(tok)
  local lo, hi, rest = tok:match("^{(" .. "[+-]?%d+%.?%d-" .. ")%.%.(" .. NUM .. ")(.-)}$")
  if lo then
    local low
    if rest ~= "" then
      low = rest:match("^,(" .. NUM .. ")$")
      if not low then return nil, "invalid range: " .. tok end
    end
    local float = (lo .. hi .. (low or "")):find("%.") ~= nil
    if not float then
      for _, v in ipairs({ lo, hi, low }) do
        local ok, e = int_arg(tonumber(v)); if not ok then return nil, e end
      end
    end
    return { "range", tonumber(lo), tonumber(hi), tonumber(low or ""), float }
  end
  if tok:sub(1, 1) == "{" then return nil, "invalid range: " .. tok end
  local t, v = tok:match("^([ifs]):(.*)$")
  if t == "s" then return { "s", v } end
  if t then
    local n = tonumber(v)
    if not n then return nil, "invalid number: " .. tok end
    if t == "f" then return { "f", n + 0.0 } end
    if n ~= math.floor(n) then return nil, "invalid integer: " .. tok end
    return int_arg(n)
  end
  if tok == "true" then return { "T" } elseif tok == "false" then return { "F" } end
  if tok:match("^[+-]?%d+$") then return int_arg(tonumber(tok)) end
  if tok:match("^[+-]?%d*%.%d+$") or tok:match("^[+-]?%d+%.$") then return { "f", tonumber(tok) + 0.0 } end
  return { "s", tok }
end

-- "OSC[@device] /a 1 ; @other /b 2"  ->  list of messages, or nil, error
-- Returns nil, nil when the name is not meant for this script.
local function parse(name)
  local dest, body = name:match("^%s*[Oo][Ss][Cc]@(%S+)%s*(.*)$")
  if not dest then body = name:match("^%s*[Oo][Ss][Cc]%s+([/@].*)$") end
  if not body then return nil, nil end
  local msgs, cur, i, own = {}, nil, 1, nil
  while true do
    i = body:find("%S", i); if not i then break end
    local c = body:sub(i, i)
    if c == ";" then
      if own and not cur then return nil, "address missing after @" .. own end
      cur, own, i = nil, nil, i + 1
    elseif not cur then
      local a = body:match("^[^%s;]+", i)
      i = i + #a
      if a:sub(1, 1) == "@" and not own then own = a:sub(2)
      elseif a:sub(1, 1) ~= "/" then return nil, "an address must start with /: " .. a
      else
        local to, e
        if own or dest then to, e = parse_dest(own or dest)
        elseif devices[1] then to = { devices[1] }
        else e = "no device yet, use the Devices button" end
        if not to then return nil, e end
        cur = { addr = a, args = {}, to = to }
        msgs[#msgs + 1] = cur
      end
    elseif c == '"' then
      local e = body:find('"', i + 1, true)
      if not e then return nil, "missing closing quote" end
      cur.args[#cur.args + 1] = { "s", body:sub(i + 1, e - 1) }; i = e + 1
    else
      local t = body:match("^[^%s;]+", i)
      local arg, e = parse_arg(t); if not arg then return nil, e end
      if arg[1] == "range" then cur.range = true end
      cur.args[#cur.args + 1] = arg; i = i + #t
    end
  end
  if #msgs == 0 or (own and not cur) then return nil, "message missing" end
  return msgs
end

local function pad(s) return s .. ("\0"):rep(4 - #s % 4) end

local function resolve_range(a, x)
  local v = (a[4] and x <= 0) and a[4] or a[2] + (a[3] - a[2]) * x
  if a[5] then return "f", v + 0.0 end
  return "i", math.floor(v + 0.5)
end

-- x: curve position, 0..1
local function encode(m, x)
  local tags, data, show = ",", "", m.addr
  for _, a in ipairs(m.args) do
    local t, v = a[1], a[2]
    if t == "range" then t, v = resolve_range(a, x or 0) end
    tags = tags .. t
    if t == "i" then data = data .. string.pack(">i4", v)
    elseif t == "f" then data = data .. string.pack(">f", v)
    elseif t == "s" then data = data .. pad(v) end
    show = show .. " " .. (v == nil and (t == "T" and "true" or "false")
      or t == "f" and ("%.4f"):format(v) or tostring(v))
  end
  return pad(m.addr) .. pad(tags) .. data, show
end

---------------------------------------------------------------- bridge

local bridge = {}

local function bridge_write(line)
  if not bridge.file then return end
  bridge.file:write(line, "\n"); bridge.file:flush()
  bridge.size = bridge.size + #line + 1
  if bridge.size > MAX_QUEUE then
    local nxt = io.open(bridge.base .. "." .. (bridge.n + 1), "wb")
    if nxt then
      bridge.n = bridge.n + 1
      bridge.file:write("N " .. bridge.n .. "\n"); bridge.file:close()
      bridge.file, bridge.size = nxt, 0
    end
  end
end

local function bridge_stop()
  if bridge.file then
    bridge.file:write("Q\n"); bridge.file:close(); bridge.file = nil
  end
end

local function bridge_start()
  bridge_stop()
  local helper = DIR .. SEP .. (WINDOWS and "bridge.ps1" or "bridge.pl")
  local base = ("%s%squeue_%d_%d"):format(DIR, SEP, os.time(), math.floor(r.time_precise() * 1000) % 1000000)
  local f = write_if_changed(helper, WINDOWS and PS1 or PERL) and io.open(base .. ".1", "wb")
  if not f then log("Cannot write to " .. DIR, "err"); return end
  bridge = { file = f, base = base, n = 1, size = 0, t0 = r.time_precise(), ping = 0, errs = 0 }
  if WINDOWS then
    r.ExecProcess(('powershell.exe -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File "%s" "%s"')
      :format(helper, base), -2)
  else
    r.ExecProcess(('/usr/bin/perl "%s" "%s"'):format(helper, base), -1)
  end
end

local function bridge_poll(now)
  if not bridge.file then return end
  if now - bridge.ping < 1 then return end
  bridge.ping = now
  bridge_write("P")
  if not bridge.ready then
    if read_file(bridge.base .. ".ok") then
      bridge.ready = true; log("Network bridge ready", "ok")
    elseif now - bridge.t0 > 10 and not bridge.warned then
      bridge.warned = true
      log("The network bridge does not start (antivirus?)", "err")
    end
  end
  local e = read_file(bridge.base .. ".err")
  if e and #e > bridge.errs then
    for l in e:sub(bridge.errs + 1):gmatch("[^\r\n]+") do log("Network: " .. l, "err") end
    bridge.errs = #e
  end
end

local function send(m, x, quiet)
  local packet, show = encode(m, x)
  local hex = packet:gsub(".", function(c) return ("%02x"):format(c:byte()) end)
  local names = {}
  for _, d in ipairs(m.to) do
    if d.on then
      bridge_write(("S %s %d %s"):format(d.host, d.port, hex))
      names[#names + 1] = d.name
    end
  end
  show = (#names > 0 and table.concat(names, ",") or "(device off)") .. "  " .. show
  if not quiet then log(show) end
  return show
end

---------------------------------------------------------------- markers

local enabled, when_stopped = true, r.GetExtState(SECTION, "stopped") == "1"

local function each_marker(fn)
  local i = 0
  while true do
    local ret, isrgn, pos, _, name = r.EnumProjectMarkers(i)
    if ret == 0 then return end
    if not isrgn then fn(pos, name) end
    i = i + 1
  end
end

-- Fires the markers in [a, b[
local function fire(a, b)
  if b <= a or not enabled then return end
  local due = {}
  each_marker(function(pos, name)
    if pos >= a and pos < b then due[#due + 1] = name end
  end)
  for _, name in ipairs(due) do
    local msgs, e = parse(name)
    if msgs then
      for _, m in ipairs(msgs) do
        if m.range then log("A {..} range only works in curves: " .. name, "err") else send(m) end
      end
    elseif e then log("Marker skipped, " .. e .. "  <" .. name .. ">", "err") end
  end
end

---------------------------------------------------------------- curves

local curve_state = {}
local tp = { state = 0 }   -- transport state

local function curve_fx(tr)
  for i = 0, r.TrackFX_GetCount(tr) - 1 do
    local _, ident = r.TrackFX_GetNamedConfigParm(tr, i, "fx_ident")
    local _, name = r.TrackFX_GetFXName(tr, i, "")
    if (ident or ""):find("osc_curve", 1, true) or (name or ""):find("OSC Curve", 1, true)
      or (ident or ""):find("osc_courbe", 1, true) then return i end
  end
end

local function each_curve(fn)
  for i = 0, r.CountTracks(0) - 1 do
    local tr = r.GetTrack(0, i)
    local _, name = r.GetSetMediaTrackInfo_String(tr, "P_NAME", "", false)
    if name:match("^%s*[Oo][Ss][Cc][@%s]") then
      local fx = curve_fx(tr)
      if fx then fn(tr, fx, name) end
    end
  end
end

-- active: send ; force: send even without a change
local function curves(active, force)
  each_curve(function(tr, fx, name)
    local key = r.GetTrackGUID(tr)
    local st = curve_state[key]
    if not st or st.name ~= name then
      local msgs, e = parse(name)
      if e then log("Curve skipped, " .. e .. "  <" .. name .. ">", "err") end
      st = { name = name, msgs = msgs, last = {}, fresh = true }
      curve_state[key] = st
    end
    if not st.msgs then return end
    local x = math.max(0, math.min(1, r.TrackFX_GetParamNormalized(tr, fx, 0)))
    local on = active and enabled and r.GetMediaTrackInfo_Value(tr, "B_MUTE") == 0
    for i, m in ipairs(st.msgs) do
      if m.range then
        local packet = encode(m, x)
        if not active then
          st.last[i] = packet            -- stopped: remember without sending
        elseif not on then
          st.last[i] = nil               -- muted: send again when unmuted
        else
          -- a curve first seen while stopped does not send by itself
          if st.fresh and tp.state ~= 1 then st.last[i] = packet end
          if force or st.last[i] ~= packet then st.show = send(m, x, true) end
          st.last[i] = packet
        end
      end
    end
    st.fresh = false
  end)
end

local function new_curve()
  local ok, s = r.GetUserInputs("New OSC curve", 1, "Message:,extrawidth=380,separator=|",
    (devices[1] and "OSC@" .. devices[1].name or "OSC") .. " /address {0.0..1.0}")
  if not ok or s == "" then return end
  local name = s:match("^%s*[Oo][Ss][Cc][@%s]") and s or "OSC " .. s
  local msgs, e = parse(name)
  local has = false
  for _, m in ipairs(msgs or {}) do has = has or m.range end
  if not has then
    r.MB(e or "A range is needed, for example {0..100} or {0.0..1.0}.", TITLE, 0); return
  end
  r.Undo_BeginBlock()
  local idx = r.CountTracks(0)
  r.InsertTrackAtIndex(idx, false)
  local tr = r.GetTrack(0, idx)
  r.GetSetMediaTrackInfo_String(tr, "P_NAME", name, true)
  r.SetMediaTrackInfo_Value(tr, "B_MAINSEND", 0)
  -- no anticipative processing, or the curve would be read ahead of time
  r.SetMediaTrackInfo_Value(tr, "I_PERFFLAGS", 3)
  local fx = -1
  for _, id in ipairs({ "JS:OSC/osc_curve.jsfx", "JS: OSC Curve", "OSC/osc_curve.jsfx" }) do
    fx = r.TrackFX_AddByName(tr, id, false, -1)
    if fx >= 0 then break end
  end
  if fx >= 0 then r.GetFXEnvelope(tr, fx, 0, true) else r.DeleteTrack(tr) end
  r.Undo_EndBlock("New OSC curve", -1)
  r.TrackList_AdjustWindows(false); r.UpdateArrange()
  if fx < 0 then
    r.MB("REAPER does not see the \"OSC Curve\" effect yet.\nRestart REAPER once, then try again.", TITLE, 0)
  else log("Curve created: " .. name, "ok") end
end

---------------------------------------------------------------- transport

local function transport(now)
  local proj = r.EnumProjects(-1)
  if proj ~= tp.proj then
    tp = { proj = proj, state = 0 }; curve_state = {}
  end
  local ps = r.GetPlayState()
  local playing = ps & 1 == 1 and ps & 2 == 0
  if not playing then
    -- keep the position while paused, forget it when stopped
    tp.state = ps & 2 == 2 and 2 or 0
    if tp.state == 0 then tp.pos = nil end
    tp.force_at = nil
    curves(when_stopped, false)
    return
  end

  local pos = r.GetPlayPosition()
  local from, jumped = tp.pos, false
  local expected = tp.state == 1 and (now - tp.time) * r.Master_GetPlayRate(0) or 0
  if from and pos < from and from - pos < 0.05 then
    pos = from                                           -- jitter
  elseif not from or pos < from or pos - from > expected + 0.3 then
    jumped = true
    local ls, le = r.GetSet_LoopTimeRange(false, true, 0, 0, false)
    local wrapped = from and pos < from and r.GetSetRepeat(-1) == 1 and le > ls
      and from <= le + 0.05 and le - from < expected + 0.3 and pos >= ls and pos - ls < expected + 0.3
    if wrapped then
      fire(from, le); from = ls
    else
      -- start or jump: include a marker placed exactly on the edit cursor
      local c = r.GetCursorPosition()
      from = (pos >= c and pos - c < 0.3) and c or pos
    end
  end
  fire(from, pos)
  if jumped or tp.state ~= 1 then tp.force_at = now + SETTLE end
  tp.pos, tp.time, tp.state = pos, now, 1

  if tp.force_at then
    if now >= tp.force_at then tp.force_at = nil; curves(true, true) end
  else curves(true, false) end
end

---------------------------------------------------------------- commands

local function save_devices()
  local t = {}
  for _, d in ipairs(devices) do t[#t + 1] = ("%s|%s|%d|%d"):format(d.name, d.host, d.port, d.on and 1 or 0) end
  r.SetExtState(SECTION, "devices", table.concat(t, ";"), true)
  curve_state = {}                       -- re-read the curves with the new list
end

local function edit_device(d)
  local ok, s = r.GetUserInputs(d and "Edit device" or "Add device", 3,
    "Name (no spaces):,IP address:,UDP port:,extrawidth=120",
    d and ("%s,%s,%d"):format(d.name, d.host, d.port) or ",,")
  if not ok then return end
  local n, h, p = s:match("^%s*(.-)%s*,%s*(.-)%s*,%s*(.-)%s*$")
  local err
  if not n or not n:match("^[%w_%-]+$") then err = "The name can only use letters without accents, digits, - and _."
  elseif n:lower() == "all" then err = "\"all\" is reserved: it means every device."
  elseif find_device(n) and find_device(n) ~= d then err = "This name is already used."
  elseif not valid_host(h, p) then err = "Invalid address or port." end
  if err then r.MB(err, TITLE, 0); return end
  if not d then d = { on = true }; devices[#devices + 1] = d end
  d.name, d.host, d.port = n, h, math.tointeger(tonumber(p))
  save_devices()
  log(("Device: %s = %s:%d"):format(n, h, d.port), "ok")
end

local function device_menu()
  local items = {}
  for i, d in ipairs(devices) do
    items[i] = ("%s   %s:%d%s%s"):format(d.name, d.host, d.port, i == 1 and "   (default)" or "", d.on and "" or "   (off)")
  end
  items[#items + 1] = "Add device..."
  gfx.x, gfx.y = 126, 36
  local pick = gfx.showmenu(table.concat(items, "|"))
  if pick < 1 then return end
  local d = devices[pick]
  if not d then edit_device(); return end
  gfx.x, gfx.y = 126, 36
  local act = gfx.showmenu(("Edit %s...|Set as default|%s|Remove"):format(d.name, d.on and "Turn off" or "Turn on"))
  if act == 1 then edit_device(d)
  elseif act == 2 then table.remove(devices, pick); table.insert(devices, 1, d); save_devices()
  elseif act == 3 then d.on = not d.on; save_devices(); log(d.name .. (d.on and " on" or " off"))
  elseif act == 4 then table.remove(devices, pick); save_devices(); log(d.name .. " removed") end
end

local last_test
local function test()
  local ok, s = r.GetUserInputs("Send now", 1, "Message:,extrawidth=380,separator=|",
    last_test or (devices[1] and "OSC@" .. devices[1].name or "OSC") .. " /address 1")
  if not ok or s == "" then return end
  last_test = s
  local msgs, e = parse(s:match("^%s*[Oo][Ss][Cc][@%s]") and s or "OSC " .. s)
  if not msgs then log(e or "invalid message", "err"); return end
  for _, m in ipairs(msgs) do
    if m.range then log("A test needs a fixed value, not a range", "err") else send(m) end
  end
end

local function check()
  local good, bad = 0, 0
  local function one(kind, name, want_range)
    local msgs, e = parse(name)
    if not msgs and not e then return end
    for _, m in ipairs(msgs or {}) do
      if want_range and not m.range then e = "{min..max} range missing"
      elseif not want_range and m.range then e = "ranges only work in curves" end
    end
    if e then bad = bad + 1; log(kind .. ": " .. e .. "  <" .. name .. ">", "err") else good = good + 1 end
  end
  each_marker(function(_, name) one("Marker", name, false) end)
  each_curve(function(_, _, name) one("Curve", name, true) end)
  log(("Check: %d valid, %d error(s)"):format(good, bad), bad == 0 and "ok" or "err")
end

---------------------------------------------------------------- window

local mouse_was = 0
local function button(x, y, w, label, on)
  local hot = gfx.mouse_x >= x and gfx.mouse_x < x + w and gfx.mouse_y >= y and gfx.mouse_y < y + 26
  local g = hot and 0.38 or 0.28
  if on == true then gfx.set(0.15, g + 0.17, 0.25) elseif on == false then gfx.set(g + 0.22, 0.2, 0.18) else gfx.set(g, g, g) end
  gfx.rect(x, y, w, 26, 1)
  gfx.set(1, 1, 1)
  local tw, th = gfx.measurestr(label)
  gfx.x, gfx.y = x + (w - tw) / 2, y + (26 - th) / 2
  gfx.drawstr(label)
  return hot and gfx.mouse_cap & 1 == 1 and mouse_was == 0
end

local function draw()
  gfx.set(0.13, 0.13, 0.13); gfx.rect(0, 0, gfx.w, gfx.h, 1)
  gfx.setfont(1, "Arial", 14)
  local todo
  if button(10, 10, 110, enabled and "Sending ON" or "Sending OFF", enabled) then
    enabled = not enabled; log(enabled and "Sending on" or "Sending off")
    if enabled and tp.state == 1 then tp.force_at = r.time_precise() end
  end
  if button(126, 10, 90, "Devices") then todo = device_menu end
  if button(222, 10, 120, "New curve") then todo = new_curve end
  if button(348, 10, 60, "Test") then todo = test end
  if button(414, 10, 76, "Check") then todo = check end
  if button(10, 42, 206, when_stopped and "Curves when stopped: YES" or "Curves when stopped: NO", when_stopped or nil) then
    when_stopped = not when_stopped
    r.SetExtState(SECTION, "stopped", when_stopped and "1" or "0", true)
  end
  gfx.set(0.8, 0.8, 0.8); gfx.x, gfx.y = 226, 47
  local names = {}
  for i, d in ipairs(devices) do names[i] = d.name .. (i == 1 and "*" or "") .. (d.on and "" or " (off)") end
  gfx.drawstr("To: " .. (#names == 0 and "(no device)" or table.concat(names, ", ")))
  local y = 78
  for _, st in pairs(curve_state) do
    if st.show and y < gfx.h - 60 then
      gfx.set(0.5, 0.75, 1); gfx.x, gfx.y = 10, y; gfx.drawstr("~ " .. st.show); y = y + 18
    end
  end
  y = y + 6
  local rows = math.max(0, math.floor((gfx.h - y - 6) / 18))
  for i = math.max(1, #log_lines - rows + 1), #log_lines do
    local l = log_lines[i]
    if l[2] == "err" then gfx.set(1, 0.5, 0.4) elseif l[2] == "ok" then gfx.set(0.5, 0.9, 0.5) else gfx.set(0.85, 0.85, 0.85) end
    gfx.x, gfx.y = 10, y; gfx.drawstr(l[1]); y = y + 18
  end
  mouse_was = gfx.mouse_cap & 1
  gfx.update()
  if todo then todo(); mouse_was = 1 end
end

---------------------------------------------------------------- main loop

local last_loop, last_err
local function step()
  local now = r.time_precise()
  -- REAPER was blocked for long (sleep, dialog box): restart the bridge
  if last_loop and now - last_loop > 40 then bridge_start() end
  last_loop = now
  transport(now)
  bridge_poll(now)
end

local function guarded(fn)
  local ok, e = pcall(fn)
  if not ok and e ~= last_err then last_err = e; log("Internal error: " .. tostring(e), "err") end
end

local function loop()
  local ch = gfx.getchar()
  if ch == -1 then return end
  if ch == 32 then r.Main_OnCommand(40044, 0) end        -- space: play/stop
  guarded(step); guarded(draw)
  r.defer(loop)
end

local _, _, sec, cmd = r.get_action_context()
local function toolbar(v) r.SetToggleCommandState(sec, cmd, v); r.RefreshToolbar2(sec, cmd) end

r.RecursiveCreateDirectory(DIR, 0)
r.RecursiveCreateDirectory(FXDIR, 0)
write_if_changed(FXDIR .. SEP .. "osc_curve.jsfx", JSFX)
r.atexit(function() bridge_stop(); toolbar(0); gfx.quit() end)
toolbar(1)
gfx.init(TITLE, 500, 330)
bridge_start()
if #devices == 0 then edit_device() end
loop()
