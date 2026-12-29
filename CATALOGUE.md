# Todoroki ReaPack catalogue

Every package of the **todoroki-reapack** repository, with its documentation compiled in one place (the package README, or the `@about` text of its ReaPack header when it has no README).

ReaPack repository: `https://github.com/kazenotodoroki/todoroki-reapack/raw/main/index.xml` (*Extensions → ReaPack → Import repositories*).

_This file is generated automatically by `build_catalogue.py` on every push: do not edit it by hand, edit the READMEs and script headers instead._ Latest package update: 2026-12-29.

## Contents

| Family | Package | Type | Version | Files | Docs |
|---|---|---|---|---|---|
| Mixing & referencing | [RefLab (JSFX)](#pkg-reflab-jsfx) | JSFX | 1.7 | 1 | README |
| Mixing & referencing | [RefLab actions and Companion module](#pkg-todoroki-companion-module-reflab-lua) | Lua script | 1.6 | 206 | README |
| Mixing & referencing | [Todoroki Companion](#pkg-todoroki-companion-lua) | Lua script | 1.3 | 18 | README |
| Composition | [ChordMachineGun](#pkg-todoroki-chordmachinegun-lua) | Lua script | 1.1 | 69 | README |
| Composition | [Harmony (JSFX)](#pkg-todoroki-harmony-jsfx) | JSFX | 0.15 | 1 | README |
| Composition | [Rain (JSFX)](#pkg-todoroki-rain-jsfx) | JSFX | 1.5 | 1 | README |
| Composition | [Rain Import](#pkg-todoroki-rain-import-lua) | Lua script | 1.4 | 2 | README |
| Composition | [ChordMachineGun 2 (beta)](#pkg-beta-chordmachinegun-2) | Lua script | beta (unpublished) | – | README |
| Drums | [RS Trig Sampler (JSFX)](#pkg-rs-trig-sampler-jsfx) | JSFX | 1.4 | 1 | README |
| Drums | [RS Trig Kit Builder](#pkg-todoroki-rs-trig-kit-builder-lua) | Lua script | 1.6 | 5 | README |
| Sampling (building instruments) | [Sampling 01: Regions Creator](#pkg-todoroki-sampling-01-regions-creator-lua) | Lua script | 1.0 | 1 | @about |
| Sampling (building instruments) | [Sampling 02: Session Cleaner](#pkg-todoroki-sampling-02-session-cleaner-lua) | Lua script | 1.0 | 1 | @about |
| Sampling (building instruments) | [Sampling 03: Loops Creator](#pkg-todoroki-sampling-03-loops-creator-lua) | Lua script | 1.0 | 1 | @about |
| Sampling (building instruments) | [Sampling 04: Select Regions to export](#pkg-todoroki-sampling-04-select-regions-to-export-lua) | Lua script | 1.0 | 1 | @about |
| Sampling (building instruments) | [Sampling 05: Reaper To DecentSampler (Python)](#pkg-todoroki-sampling-05-reaper-to-ds-py) | Python (external) | 1.0 | 1 | @about |
| Sampling (building instruments) | [Sampling 05: Reaper To Kontakt (Python)](#pkg-todoroki-sampling-05-reaper-to-kontakt-py) | Python (external) | 1.0 | 1 | @about |
| Effects | [DS-8 Distortion Compressor (JSFX)](#pkg-todoroki-ds-8-distortion-compressor-jsfx) | JSFX | 1.4 | 1 | @about |
| Tools | [Param Sweep](#pkg-todoroki-param-sweep-lua) | Lua script | 1.1 | 1 | @about |
| Tools | [ZLEQ2 Curve Import](#pkg-todoroki-zleq2-curve-import-lua) | Lua script | 1.0 | 1 | @about |
| Tools | [Analog Obsession Catalogue](#pkg-todoroki-analog-obsession-catalogue-lua) | Lua script | 1.0 | 71 | @about |
| Tools | [Network Sync](#pkg-todoroki-network-sync-eel) | EEL script | 0.15 | 3 | @about |
| Tools | [OSC Markers + Curves](#pkg-todoroki-osc-markers-curves-lua) | Lua script | 0.1 | 1 | @about |
| Tools | [Portable Backup](#pkg-todoroki-portable-backup-lua) | Lua script | 1.1 | 18 | README |
| Tools | [FX Param_idx Lister](#pkg-todoroki-fxlister-fx-param-idx-lister-lua) | Lua script | 1.0 | 1 | @about |
| Tools | [FX Lua Creator (Python)](#pkg-todoroki-fxlist-fx-lua-creator-py) | Python (external) | 1.2 | 1 | @about |
| Other scripts | [Harmony Bridge](#pkg-todoroki-harmony-bridge-lua) | Lua script | 1.0 | 2 | README |
| Other scripts | [Todoroki Fullscreen](#pkg-todoroki-fullscreen-lua) | Lua script | 1.0 | 1 | @about |
| Other effects | [Orbit](#pkg-todoroki-orbit-jsfx) | JSFX | 1.4 | 1 | @about |
| Other effects | [Pendulum](#pkg-todoroki-pendulum-jsfx) | JSFX | 1.4 | 1 | @about |

*Files*: number of files installed by the ReaPack package (actions, icons, modules…).

---

## Mixing & referencing

<a id="pkg-reflab-jsfx"></a>

### RefLab (JSFX)

**Main file**: `FX/RefLab.jsfx`  
**Version**: 1.7 (2026-12-08)  
**README**: `Scripts/RefLab/Todoroki_RefLab README.md`

Compare your mix with reference tracks, right inside REAPER (JSFX, works with portable REAPER).

#### Installation (ReaPack, Todoroki repository)

Install the three packages:

1. **RefLab** (the plugin, FX category)
2. **RefLab - actions and Companion module**
3. **Todoroki Companion** (`Todoroki_Companion.lua`)

Then:

- Run the **Todoroki_Companion autostart (on-off)** action once: the Companion will start together with REAPER.
- **View > Monitoring FX > Add > JS: RefLab** (the Monitoring FX are never included in a render).

#### Reference files

- Folder: `<REAPER>/Data/references` (**REFS FOLDER** button in the plugin).
- WAV, FLAC, MP3, OGG, AIFF… The list updates by itself; **REFRESH** button to force it.
- Without the Companion, the menu shows the files that were there when the plugin opened.
- Up to about **48 minutes** of stereo audio in total for the 4 slots (at 44.1 kHz; a bit less at 48 kHz).
  The footer shows the memory used and the time still free. A file that does not fit is marked
  "TRUNCATED", and "MEMORY FULL" means you must clear a slot first.

#### Per-project memory

The loaded references, their loops and the selected reference are **saved in the project**
(.rpp file) by the Todoroki Companion, even when RefLab sits in the Monitoring FX.
When you open a project or switch project tabs, RefLab reloads the references of that project.
A project that has nothing saved yet keeps the current references.

- Remember to **save the project** (Ctrl+S): the project is marked as modified when you change a reference.
- One RefLab instance at a time (preferably in the Monitoring FX).

#### Usage

| Where | What |
|---|---|
| Slots 1 to 4 | click: choose the file; "…" or right click: menu |
| MIX / REF, **A** key | listen to the mix or the reference (15 ms crossfade) |
| MATCH | OFF / INTEGRATED / SHORT-T: automatic level alignment of the reference |
| Waveform | drag: loop; click: position; right click: loop off; **L** key |
| Speed button, **V** key | FAST 0.12 s · MEDIUM 0.4 s · SLOW 1.5 s · INF. AVG |
| Right click on the speed button, **R** key | reset the spectrum (average / smoothing) |
| SLOPE, OCT | display slope (dB/oct) and frequency smoothing |
| Wheel / Ctrl + wheel | spectrum level / range |
| PLAY, **P** key | play the references without starting the transport |

##### SLOW speed (tweaking an EQ while watching the spectrum)

In SLOW, the curves **glide smoothly in dB** towards their new value: an EQ change shows up
progressively, without jumps. When playback starts, the curve settles quickly (1.5 s), then switches
to the slow glide. When playback stops, the curve **stays frozen** ("frozen" is shown).

In **INF. AVG**, the spectrum is the average of everything played since the last reset
(silences are ignored): ideal for the overall tonal balance of a whole song.

##### Difference curve (REF − MIX)

- **CENTERED** (default): the average difference between the reference and the mix is removed, the curve
  shows the **tonal balance difference** (independent of the volume). The average offset is shown in the title.
  **ABSOLUTE**: raw difference.
- **AUTO**: the scale adapts (±3, 6, 12 or 24 dB); or a fixed scale. **E** key.
- **SMOOTH**: smoothing of the difference curve only: 1/48, 1/24, 1/12, 1/6, 1/3 (default) or 1 octave.
- Orange = the reference has more energy, blue = the mix has more.

##### Band solo and output (ISOL8 style)

The **BANDS** strip acts on what you hear, **mix and references** (LUFS meters and spectrum stay full band).

| Where | What |
|---|---|
| Click on a band, **F1 to F5** | listen to that band only (click again: back to full band) |
| Ctrl/Shift + click, right click, Shift + F1-F5 | add / remove a band (listen to several bands) |
| **FULL**, **I** key | pause / resume the band solo (the selected bands are kept) |
| Orange lines on the spectrum | drag them to move the crossover frequencies (120, 500, 2k, 6k by default) |
| **OUTPUT**: STEREO / MONO / SIDE / L / R, **M** key | monitoring mode |

Linkwitz-Riley 24 dB/oct filters: the sum of all bands is perfectly flat. When no band is soloed,
the signal is not processed at all.

#### MIDI / keyboard mapping

Every setting can be mapped in two ways:

- **Plugin parameters**: *Param* button of the FX window > *Learn*. All settings (listen, reference, match,
  trim, slope, smoothing, speed, band solo and each band, crossover frequencies, output mode,
  difference curve…), plus "[Button]" parameters for pads (toggle MIX/REF, next reference, loop,
  exclusive solo of each band, next output mode…).
  For a pad on an on/off parameter, choose *Toggle* in the Learn window.
- **"Todoroki_RefLab …" actions** (51 actions) in the action list: *Add shortcut*, then press the key or move
  the MIDI control (*Preferences > MIDI devices*: enable *Enable input for control messages*).

#### Opening a project

RefLab always starts by listening to the **MIX** when a project is opened, when REAPER starts or when you
switch project tabs, even if the project was saved while listening to a reference.

#### Toolbar icons (dark)

Every "Todoroki_RefLab …" action has a dark toolbar icon (normal / mouse over / active, 100 %, 150 % and
200 %). The Todoroki Companion copies them into `<REAPER>/Data/toolbar_icons` when it starts
(or run **Todoroki_Companion install toolbar icons**).

To use one: right click on a toolbar > *Customize toolbar…* > add the action > *Icon…* > pick the icon
with the same name as the action. On/off actions (loop, band solo, MIX/REF…) light up in orange when active.

#### Stream Deck

The repository folder `Stream Deck` contains a dark key pack (144 px) for all the actions, with an
"(on)" version for the on/off ones:

- double-click `Todoroki RefLab.streamDeckIconPack` to install it, or copy the
  `com.todoroki.reflab.sdIconPack` folder into `%appdata%\Elgato\StreamDeck\IconPacks` and restart Stream Deck;
- then pick the icons in the key's icon menu (*Icon library* > Todoroki RefLab).

To trigger the actions from the Stream Deck, give each REAPER action a keyboard shortcut and use a
*Hotkey* key, or use a Stream Deck plugin that runs REAPER actions by command ID.

#### Upgrading

- **From 1.3 / 1.4**: the actions are now named "Todoroki_RefLab …". ReaPack removes the old ones;
  re-assign the shortcuts you had made. The Companion package is now `Todoroki_Companion.lua`:
  uninstall the old "Todoroki Companion" package in ReaPack (shown as obsolete), install the new one,
  then run **Todoroki_Companion autostart (on-off)** once (it updates the startup line and stays ON).
- **From 1.1 (manual install)**: delete `<REAPER>/Effects/RefLab.jsfx` and the `<REAPER>/Scripts/RefLab`
  folder, then run **Todoroki_Companion autostart (on-off)** (it removes the old RefLab line from
  `__startup.lua`).

<a id="pkg-todoroki-companion-module-reflab-lua"></a>

### RefLab actions and Companion module

**Main file**: `Scripts/RefLab/Todoroki_Companion_Module_RefLab.lua`  
**Version**: 1.6 (2026-10-29)

Full documentation: see [RefLab (JSFX)](#pkg-reflab-jsfx).

Install together with the **RefLab** (JSFX) and **Todoroki Companion** packages.

- "Todoroki_RefLab ..." actions: map them to keys or to a MIDI controller
- Companion module: opens `<REAPER>/Data/references`, keeps the file list up to date
  and remembers the references of each project

<a id="pkg-todoroki-companion-lua"></a>

### Todoroki Companion

**Main file**: `Scripts/Todoroki Companion/Todoroki_Companion.lua`  
**Version**: 1.3 (2026-10-29)  
**README**: `Scripts/Todoroki Companion/Todoroki_Companion README.md`

A **single** background service for all the Todoroki tools. Only one script runs all the time;
each tool adds its own **module** to it instead of starting its own background script.

- **Todoroki_Companion** action: starts the service (run the action again = stop it; state shown on toolbars).
- **Todoroki_Companion autostart (on-off)**: start together with REAPER (a line in `Scripts/__startup.lua`,
  path relative to the REAPER folder → fine with portable REAPER, even if the drive letter changes).
- **Todoroki_Companion status and modules**: reloads the modules and prints the log in the console.
- **Todoroki_Companion install toolbar icons**: copies the dark toolbar icons of every Todoroki package into
  `<REAPER>/Data/toolbar_icons` (done automatically when the Companion starts, for missing or changed files).

Debug: `reaper.SetExtState("Todoroki_Companion", "debug", "1", false)` prints the log live.

---

#### Adding a module (for a future tool: drum triggers, sample finder…)

1. Create a file named **`Todoroki_Companion_Module_<Name>.lua`** anywhere in the repository
   (e.g. `Scripts/DrumTrig/Todoroki_Companion_Module_DrumTrig.lua`). The Companion looks for these files
   in the whole installed repository folder (`Scripts/Todoroki/…`, 4 levels deep).
2. Declare it in the `@provides` of the tool's package (without `[main]`).
3. Run **Todoroki_Companion status and modules** (or restart REAPER) to load it.

```lua
-- Todoroki_Companion_Module_DrumTrig.lua
local M = {
  name     = "DrumTrig",   -- unique name (used by the API)
  gmem     = "DrumTrig",   -- optional: gmem namespace attached before each call
  interval = 1.0,          -- optional: period of M.slow in seconds (1.5 by default)
}

function M.init(C) end     -- when loaded
function M.tick(C) end     -- every cycle (~30/s): keep it very short
function M.slow(C) end     -- every `interval` seconds
function M.exit(C) end     -- when stopping or reloading

-- commands callable from a Lua script through the API
M.commands = {
  find_samples = function(C, arg)
    -- arg and the return value are strings
    return "ok"
  end,
}

return M
```

An error inside a module is caught and logged; after 20 errors the module is disabled,
the other modules keep running.

##### Toolbox `C` passed to the modules

| Function | Purpose |
|---|---|
| `C.res`, `C.sep`, `C.dir` | REAPER folder, path separator, Companion folder |
| `C.path(a, b, …)` | join paths |
| `C.now()` | `time_precise()` |
| `C.log(who, msg)` | log (console when debug is on) |
| `C.get(k, def)` / `C.set(k, v, persist)` | settings (ExtState section `Todoroki_Companion`) |
| `C.open_folder(dir)` | opens a folder (Explorer / Finder) |
| `C.list_files(dir, exts)` / `C.list_dirs(dir)` | folder content, sorted, REAPER cache cleared |
| `C.AUDIO_EXT` | `{ wav, flac, mp3, ogg, aif, aiff, wv, opus }` |
| `C.scan(root, opts)` | **asynchronous recursive scan** (4 ms max per cycle, never freezes REAPER) |
| `C.gmem_write_string(base, s, max)` / `C.gmem_read_string(base, max)` | strings in gmem for JSFX |
| `C.module(name)`, `C.reload()` | access another module, reload |

```lua
-- example: index a sample library without freezing REAPER
local job = C.scan("D:/Samples/Drums", {
  exts = C.AUDIO_EXT, max_depth = 12,
  on_file = function(path, name) end,            -- optional, called for each file
  on_done = function(files, job) C.log("DrumTrig", #files .. " samples") end,
})
-- job.done, job.files, job.dirs_done, job.cancel()
```

---

#### Using the Companion from a Lua script

```lua
local dir = reaper.GetExtState("Todoroki_Companion", "dir")
if dir == "" then dir = reaper.GetResourcePath() .. "/Scripts/Todoroki/Scripts/Todoroki Companion/" end
local TC = dofile(dir .. "Todoroki_Companion_API.lua")

if not TC.running() then TC.start() end

TC.request("DrumTrig", "find_samples", "kick", function(ok, result)
  reaper.ShowConsoleMsg(tostring(result) .. "\n")
end)
```

| Function | Purpose |
|---|---|
| `TC.running()` / `TC.start()` | service state / start |
| `TC.modules()` / `TC.has(name)` | loaded modules |
| `TC.call(module, cmd, arg)` → id, then `TC.result(id)` | manual asynchronous call |
| `TC.request(module, cmd, arg, cb, timeout)` | call with a `cb(ok, value)` callback |
| `TC.open_folder(path)` | open a folder |
| `TC.install_toolbar_icons(only_new)` | copy the `toolbar_icons` folders of the packages into `Data/toolbar_icons` |

Module `"core"`: `ping`, `version`, `reload`, `modules`, `open_folder`, `log`.

#### Using the Companion from a JSFX

A JSFX cannot see ExtState: it goes through **gmem** (`options:gmem=<Name>`), with a module of the same name.
Recommended convention (the one RefLab uses):

| Slot | Purpose |
|---|---|
| `gmem[0]` | heartbeat written by the module every cycle (lets the JSFX know the Companion is running) |
| `gmem[1]` | request from the JSFX to the module (reset to 0 by the module) |
| `gmem[2]` | command from the REAPER actions to the JSFX (reset to 0 by the JSFX) |
| `gmem[3…99]` | free (versions, counters…) |
| `gmem[100…]` | data (strings: 1 character per slot, 0 terminated) |

#### Toolbar icons for a new tool

Put the icons in a `toolbar_icons` folder next to the tool's scripts (`toolbar_icons/*.png` at 100 %,
`toolbar_icons/150/` and `toolbar_icons/200/` for HiDPI; each file = 3 states side by side: normal,
mouse over, active), and declare the three folders in the package's `@provides`. The Companion installs
them by itself.

To keep something **per project** (like RefLab's references), store it from the module with
`reaper.SetProjExtState(0, "<Name>", key, value)`: it is saved in the .rpp file. Watch the
current project with `reaper.EnumProjects(-1)` to reload it when the user opens a project or changes tab.

---

## Composition

<a id="pkg-todoroki-chordmachinegun-lua"></a>

### ChordMachineGun

**Main file**: `Scripts/ChordMachineGun/Todoroki_ChordMachineGun.lua`  
**Version**: 1.1 (2026-11-01)  
**README**: `Scripts/ChordMachineGun/Todoroki_ChordMachineGun README.md`

Chord generator for REAPER, based on **ChordGun** by pandabot (MIT licence). It installs next to ChordGun without changing it, and a ChordGun update through ReaPack never overwrites it.

#### Installation
With ReaPack (recommended): add `https://github.com/kazenotodoroki/todoroki-reapack/raw/main/index.xml` in *Extensions → ReaPack → Import repositories*, then install **ChordMachineGun**. Every action shows up in the *Main* and *MIDI Editor* sections.

By hand: copy the `ChordMachineGun/` folder into `Scripts/`, then load `Todoroki_ChordMachineGun.lua`, `Todoroki_ChordMachineGun history.lua` and the actions you want with *Actions → New action → Load ReaScript*.

Recommended: the **js_ReaScriptAPI** extension (ReaPack), for Ctrl/Alt + digits and window pinning.

ChordMachineGun stores its settings in the project, separately from ChordGun: both can run at the same time.

#### History
The **History** button at the top of the main window opens (or closes) a separate window.

- Every chord you play or insert becomes a button, with its actual voices (position, voice leading, channels, doublings, drone).
- An immediate repeat of the same chord is not duplicated.
- A blue bar on the left marks a chord that was inserted into an item.
- The blue label in the top right shows where the chord came from ("V of C major", "R of C"…).

Controls:
- **click** or **← →**: replay the chord exactly as it was played. **↑ ↓**: previous / next row.
- **Shift+click** or **Shift+Enter**: insert it into the MIDI editor (or replace the selected notes).
- **Del**: remove the chord. **Right-click**: menu (replay, insert, remove, clear all).
- The round button pins the window (js_ReaScriptAPI). Right-click an empty area to dock it.

Replaying from the history **does not add** to the history. The replayed chord does become the voice leading reference, so you can carry on naturally.

The history is saved in the project (last 300 chords).

#### Controllers (CC and velocity)
Three sliders at the top of the right panel.

- **CC 1 and CC 2**
  - Click the label to change the CC: Modulation, Expression, Volume, Brightness…, or **Other…** for any number.
  - By default each slider follows the same CC number coming from your controller.
- **Velocity**: the velocity of the chords you play and insert (1 to 127). When notes are replaced, they keep their original velocity.

For every slider:
- **Mouse**: drag, or use the wheel (Shift = steps of 10).
- **L** (Learn): then move any knob or fader; it will drive the slider. The learned input is shown ("← CC 21").
- **Cancel a Learn**: click **L** again, press **Esc**, or wait 10 seconds.

CCs are sent like the chords, through the virtual keyboard, to the armed track receiving it. With a split, they go to every channel used by the voices.

Your controller must be enabled as a MIDI input in REAPER's preferences.

#### Drone
One or more fixed notes played under every chord. They never move and **voice leading ignores them**: they are not part of the voicing and they are filtered out when the reference chord is analysed (keyboard, playback, item).

- **Drone** switch: turns the drone on or off.
- **Notes**: click **+** to add the scale tonic, the scale fifth, both, the root of the selected chord, the notes of the current chord, the notes selected in the MIDI editor, or type notes (`C2 G2`, `F#1`, `Bb3`, or MIDI numbers; C4 = middle C). Click a note to remove it.
- **Channel**: the drone can go to its own MIDI channel (for example another instrument), or to the default channel.
- **Hold between chords** (on by default): in preview the drone keeps sounding continuously and is never re-attacked. Off: it is played again with each chord.
- Inserted chords always get the drone notes written under them.
- When a chord voice falls on the same note and channel as the drone, the drone wins: the held note is never cut by the next chord.

Action: `toggle drone`.

#### Voice leading
Turn on **Voice leading**, then choose where the reference chord comes from. The reference chord is analysed continuously and shown in the panel (recognised name, notes, source).

- **Live** (default). The reference is, in order of priority:
  1. the chord **held on the MIDI keyboard**;
  2. during **playback**, the chord sounding under the play cursor;
  3. otherwise the most recent of the last keyboard chord and the last ChordMachineGun chord.

  As soon as you trigger a new chord in ChordMachineGun, it is voiced from that chord.
- **MIDI item**. The reference is the chord before the edit cursor in the item. When several selected chords are replaced, each one is voice-led from the previous one.

Your keyboard must be enabled as a MIDI input in REAPER's preferences. It does not need to be armed. ChordMachineGun's own previews (virtual keyboard) are ignored.

**Sel.** sets the selected notes as the reference. **↺** clears it.

Rules applied:
- no parallel fifths or octaves, and no direct ones in the outer voices;
- no voice overlap;
- the 7th resolves down, the leading tone rises;
- the root is preferred for doubling;
- the register follows the analysed chord.

**Inversion** chooses the bass note. **Voices**: auto (= number of notes in the reference) or 2 to 8.

#### Keys
- **← →**: change degree, **↑ ↓**: change chord type. This selects **without playing**: the chord and its voicing are displayed.
- **Enter**: play the selected chord. **Shift+Enter**: insert it.
- **+ / −**: octave.
- **Shift+← →**: move the edit cursor by one grid step.
- **1-7**: play the scale chords, **Shift+1-7**: insert them. **a-j / q-u / z-m**: single notes (as in ChordGun).
- **0** or middle click: stop all notes (including the drone).

#### Ctrl and Alt: reliable keys
With Ctrl or Alt held, REAPER does not always pass digits and arrows to the script. ChordMachineGun therefore reads the physical key state through the **js_ReaScriptAPI** extension. The numeric keypad works too.

Without the extension, a fallback decoding is tried, but it is less reliable. Clicking in the row always works.

#### Degrees of the chord's scale (Ctrl)
Hold **Ctrl** (Ctrl or Cmd on macOS). A row above the grid shows the 7 degrees of the scale whose tonic is the root of the selected chord.

Example in C major: with G selected, the row shows G Am Bm C D Em F#dim.
- **Ctrl+5** plays D.
- **Ctrl+4** plays C.
- **Ctrl+Shift+digit** (or Shift+click) inserts the chord.

The selection does not move. In blue: chords that are not in the main scale.

Scale choice, in the panel (**Degrees (Ctrl)**):
- **From chord**: major chord → major scale, minor chord → natural minor.
- **Scale type**: same type as the main scale.

Actions: `borrowed scale chord 1` … `7`.

#### Neo-Riemannian transformations (Alt)
Hold **Alt** (Option on macOS). The row shows the transformations of the selected chord's triad (a 7th chord is reduced to its triad).

| Key | Transformation | From C |
|---|---|---|
| 1 | **P** parallel | Cm |
| 2 | **L** leading-tone exchange | Em |
| 3 | **R** relative | Am |
| 4 | **N** Nebenverwandt (RLP) | Fm |
| 5 | **S** slide (LPR) | C#m |
| 6 | **H** hexatonic pole (LPL) | Abm |
| 7 | **PR** chromatic mediant | Eb |

Navigation (with **Alt** held):
- **← →**: move the focus over the 7 cells, without playing.
- **Enter** or **digit 1…7**: play the transformation. You stay on the same level.
- **↓**: go down into the focused cell. It becomes the new starting point, without playing.
- **↑**: go up one level, without playing.
- Add **Shift** to insert instead of play.
- **Click** a cell to play it. **Click** a step of the path (e.g. `C → Am → F`) to jump back to it.

You can explore suggestions of suggestions silently and only listen to what you like. The path restarts when you pick another chord in the grid.

The global `PLR 1…7` actions (window closed) play the transformation **and** go down into it, so you can chain them without seeing the row. `PLR back` goes up and plays the chord.

#### Pin the window
The pin button in the top right keeps the window on top.
- It needs the **js_ReaScriptAPI** extension (ReaPack).
- It is disabled while the window is docked.

#### Custom position
From lowest to highest, e.g. `1 5 3 13 9`.
- Tokens: `1` (or R), `2 3 4 5 6 7 9 11 13`. Without an accidental, 3/5/7/6 come from the chosen chord and the extensions (9, 11, 13) come from the scale.
- Accidentals: `b9 #9 #11 b13 b5 #5 b7 7M` (or `maj7`, `m3`).
- `+` after a token = one octave higher (e.g. `1 5+ 3`).
- With voice leading: the position is kept and the closest register is chosen.
  **Auto inversion**: also picks the closest rotation (ideal for Drop 2 / Drop 3).

#### Voices & MIDI channels
- **Bass**: *Lowest note* (voice 1 is the lowest note, whatever its function) or *Root* (separate bass voice, under the chord).
- **Split** (presets):
  - **None**: every voice on the MIDI editor channel.
  - **All**: voice 1 → channel 1, voice 2 → channel 2…
  - **Bass only**: bass → channel 1, all upper voices → channel 2.
- **Channel per voice**: click a voice's `ch …` badge to choose its channel (1 to 16, or the default channel). The split then switches to *custom*.
- **Doublings**: `+` on a voice adds an octave, a fifth, a third (chromatic or in the scale) or a free value (`7`, `-12`, `d2` = 2 scale steps). Click a chip to remove it. They work **with or without split** and go out on their voice's channel.
- **Create tracks**: one track per channel in use, fed by a MIDI send filtered on that channel (non-destructive). With *Bass only* you get 2 tracks: bass and chord.
- **Explode MIDI item**: copies each channel's notes into an item on a new track.

#### Actions
Every action starts with `Todoroki_ChordMachineGun …` in the action list:
scale chords and notes (as in ChordGun), `toggle voice leading`, `toggle custom position`, `toggle MIDI channel per voice` (None ↔ All), `toggle drone`, `reset voice leading reference`, `toggle voice leading source (live - item)`, `set voice leading reference from selected notes`, `explode MIDI item to voice tracks`, `borrowed scale chord 1…7`, `PLR 1…7`, `PLR back`, and the `history` window script.

<a id="pkg-todoroki-harmony-jsfx"></a>

### Harmony (JSFX)

**Main file**: `FX/Todoroki Harmony.jsfx`  
**Version**: 0.15 (2026-12-15)  
**README**: `Scripts/Harmony/Todoroki_Harmony README.md`

ChordMachineGun 2 as a JSFX (`FX/Todoroki Harmony.jsfx`): it sits on the track, sends MIDI, and keeps
the voicing engine, the MIDI channels and the doublings of ChordMachineGun 2 unchanged.
No synth inside: put an instrument (or several, one per channel) after it.

There are no Ctrl / Alt / Shift / Space combinations any more: every function is a button or a tab.

#### Install

One file, nothing else: copy `Todoroki Harmony.jsfx` into REAPER's `Effects` folder
(*Options → Show REAPER resource path*), then in the FX browser press **F5**. Or ReaPack → *Todoroki Harmony*. Add **JS: Harmony** to a track, arm the track for MIDI input
(and turn on monitoring) to play it from a keyboard.

#### The PLAY page (like the Play screen of Chorder)

- **Header**: key, scale, octave (− / +, keypad * and /), **STOP**. **PLAY | RAIN** tabs.
- **Chord**: name, function and notes of the last chord.
- **Colors**: 7 9 11 13 sus2 sus4 no3, on every chord (sus2 / sus4 / no3 are exclusive). `x` clears.
- **HOLD** (on: the chord sounds until the next one, as in ChordMachineGun 2; off: it stops when you
  release the pad or the keys), **SMOOTH** (voice leading: each chord moves as little as possible from the last one), **BASS ROOT**, **DRONE**, **STOP**.
- **Degrees**: one pad per degree. Click = play. **Long press or right click = variants**: every chord type
  of the degree, the colors and the inversion. Purple pads are outside the key.
- **Borrowed** (from the chord / scale type / parallel), **PLR** (CHAIN: each PLR chord played becomes the
  new origin; BACK), **Substitutions**: rows of pads that follow the last chord.

#### Keys (window focused)

| Key | Action |
|---|---|
| 1 … 7 (top row or numeric keypad) | play the degree |
| 0 | stop |
| + / − (keypad) | the **next** chord is voiced moving **up** / **down**: its upper voices rise (or fall), the top voice leading, while the bass stays free (contrary motion welcome). The classical rules still hold: no parallel fifths or octaves, no crossing, the leading tone and the seventh resolve. Works with or without SMOOTH (the next chord starts from the last one). "NEXT CHORD: VOICES UP" shows under the chord; press the same key again to cancel |
| * / / (keypad), = / _ | octave |
| ← → | select the degree (no sound) |
| ↑ ↓ | chord type of the degree (no sound) |
| Esc | close the variants |
| Enter | play the selected chord |
| Tab | PLAY / RAIN |

#### Panel (right, scrolls with the wheel)

- **MIDI OUT**: CHORDS SENT / MUTED (muted: only Rain plays, Harmony still drives it), default channel,
  velocity (also a slider, automatable). Also CHORDS OUT on the PLAY page.
- **MIDI KEYBOARD**
  - *Play chords*: a chord played on the keyboard is recognised (C E G, Eb G C, D F A C…), then played again
    exactly as if its degree had been pressed: position, voice leading, bass, channels per voice,
    doublings, drone. Chords outside the key are played as recognised. Your own notes are not passed
    through (turn on **THRU** to hear them as well). **LATCH**: the chord keeps sounding after the keys are released.
  - *Reference*: the chord held on the keyboard becomes the voice-leading reference; notes pass through.
- **CONTROLLERS**: two CC faders (CC 1 and CC 11 by default, `CC` changes the number, `L` learns from a
  controller). The faders are sliders of the JSFX: automate them with envelopes.
- **DRONE**: ON, HOLD, channel; type the notes (`C2 G2`, `F#1`, `Bb-1` or MIDI numbers) then Enter, or `+`
  (tonic, fifth, both, notes of the current chord, clear).
- **VOICE LEADING**: ON, number of voices (auto…8), `R` resets the reference. The reference shown is the
  last chord or the MIDI keyboard.
- **BORROW ROW**: from the chord, scale type, parallel.
- **POSITION**: custom positions (low → high: `1 5 3 7`, `3 5 7 9`, `R`, `+` = octave up), presets,
  auto inversion.
- **ADD VOICES**: notes added to every chord, by chord tone: *Bass -8va*, *Root below* (the root under
  the chord), *Root / 3rd / 5th / 7th +8va* (that chord tone one octave above), *Top +8va*. They also apply to
  the chords played on the MIDI keyboard (Play chords), on the channel of the voice they double.
- **VOICES & MIDI CHANNELS** — the "split":
  - BASS: lowest note or root in the bass (bass root adds the root under the voicing).
  - SPLIT: none (every voice on MIDI OUT), all (voice 1 → first channel, voice 2 → next…), bass only
    (bass → first channel, upper voices → the next one).
  - One line per voice, as in ChordMachineGun 2: click its channel to choose one (the split becomes *custom*),
    `+` adds doublings (octaves, chromatic intervals, scale intervals, *Custom...*: semitones like `7` / `-12`
    or scale steps like `d2`, then Enter; *Clear this voice's doublings*), click a doubling (x) to remove it,
    `clear` removes them all. Doublings also apply to chords played on the MIDI keyboard (Play chords).

#### Rain inside Harmony

The RAIN tab is the Rain JSFX. It starts stopped: **RUN / STOP** at the top of its panel (it runs while
REAPER plays, or all the time with *Run when stopped*). It plays on **channel 2** by default (MIDI page),
so give it its own instrument. **Notes from** (NOTES page): *Scale* (the key of Harmony), *Harmony* (the last
chord played in Harmony: pads, keys, or a chord played on the MIDI keyboard), *Progression*, *Sequence*. The keys of the keyboard do not make drops
(turn on *Keys make drops* for that).

Up to 5 more sources (SOURCES page), each with its own notes (or one fixed note) and MIDI channel.
**FULL** (corner of the picture) shows Rain, Pendulum or Orbit alone in the whole window (16:9: console on the
left, readouts on the right; Esc to leave); **LOG** shows the white impact console; **RESTART** starts again.
Each of the three can be started / stopped / restarted from a MIDI note (MIDI page → TRIGGER, with LEARN);
those notes are checked first and do not play chords.

#### Tabs

**PLAY · PROGRESSIONS · MODULATION · SKETCH · HISTORY · RAIN · PENDULUM · ORBIT** (Tab cycles through them).

**PENDULUM** and **ORBIT** are the Pendulum and Orbit JSFX (see their README), on channels 3 and 4, following
Harmony's last chord (*Notes from: Harmony*).

- **PROGRESSIONS**: the progressions of the current scale, from ChordMachineGun 2's library (most used, most
  beautiful), in the current key. Click a chord to hear it (voicing, colors and voice leading apply).
  **+ SKETCH** copies the progression into the selected sketch slot, **INSERT** writes it at the edit cursor.
- **MODULATION**: from your key to any key (or one of the usual targets: dominant, subdominant, relative,
  parallel, up a step, up a half step, mediants). Each path starts on your tonic chord and lands on the new
  one: pivot chords, ii-V-I, dominant, backdoor, neo-Riemannian chain, chromatic mediant.
  **SWITCH TO THAT KEY** changes the key.
- **SKETCH**: 7 slots (A-G) of up to 16 chords. **+ LAST** adds the chord you just played, **HISTORY** replaces
  the slot with the last 4 or 8 chords played; right click a chord to move or remove it.
- **HISTORY**: every chord played, newest first. Click to play it again exactly (same notes and channels).
  The last 8 are also at the bottom of the PLAY page.
- **Next-chord hints**: after a chord, the degree pads show 1, 2, 3 on the chords that usually follow it
  (learnt from the progressions of the scale); "-> G7" when the suggested type is not the one on the pad.
  On / off in the panel.

#### Writing chords into REAPER: the Harmony Bridge

A JSFX cannot write MIDI items, so run the action **Todoroki_Harmony Bridge** once (it stays in the background;
run it again to stop it). The panel shows whether it is running.

- **Drag and drop**: press a chord (pad, row, chip, history) or the name of a progression or the `::` of a
  sketch, drag it out of Harmony's window and release it over a track: the chords are written where you
  release (snapped to the grid when snapping is on), into the MIDI item under the mouse or into a new one.
- **INSERT** (progressions, modulation, sketch, history, *INSERT LAST* in the panel): at the edit cursor, into the
  MIDI item open in the MIDI editor, otherwise into a new item on the selected track; the edit cursor moves to
  the end so the next INSERT follows.
- **CHORD LENGTH** (panel): length of each chord written, in beats.

The notes written are exactly the notes Harmony plays: voicing, voice leading, channels per voice,
doublings, added voices, drone.

#### Real full screen (no REAPER bars)
FULL fills the FX window. To cover the **whole screen** (no REAPER title bar, no FX window header), run the
action **Todoroki_Fullscreen** once per session (or add it to your startup actions; it needs the
js_ReaScriptAPI extension). Then FULL turns the floating FX window into a borderless window over its
monitor, and EXIT (or Esc in Harmony) puts it back.

<a id="pkg-todoroki-rain-jsfx"></a>

### Rain (JSFX)

**Main file**: `FX/Todoroki Rain.jsfx`  
**Version**: 1.5 (2026-12-15)  
**README**: `Scripts/Rain/Todoroki_Rain README.md`

Generative MIDI effect for REAPER. Drops fall from an emitter at the top, bounce on lines you draw at any angle, and play their note at every impact. Rain only sends MIDI: put a synth after it on the same track, or record the track's MIDI output.

Two files:
- **Rain** (`FX/Todoroki Rain.jsfx`): the effect, with its own window.
- **Todoroki_Rain Import** (action): opens a `.rain` made in the Chorder Android app, or a ChordMachineGun progression, in the Rain of the selected track.

#### Start
1. Add **JS: Rain** to a track, then a synth after it.
2. Press play (or leave **Run when stopped** on: the rain also falls when REAPER is stopped, at the project tempo).
3. Drag the emitter at the top to move it (its small hollow square sets the width). Click the empty space to add a line. Drag a line to move it, drag its ends to turn and stretch it. Mouse wheel over a line turns it, Shift + wheel stretches it, right-click deletes it.

#### Pages
| Page | What it sets |
|---|---|
| **Emit** | Generator on/off, note at birth, emission (Uniform, Gauss, Center, LFO), centre, width / spread / depth, LFO period and shape, rate (1/1 … 1/16T), density (chance of a drop on each step), intensity, humanize, drift, lanes |
| **Notes** | Notes from (Scale, Play, Progression, Sequence), pick (Position, Random, Up, Down, Up-Down), key, scale (the 21 ChordMachineGun scales), octave, range, note length, note on the ground, velocity range |
| **Bounce** | Bounce (elasticity), velocity loss per bounce, split (1 = no split, up to 6 drops), split angle, split depth (how many impacts split), max bounces, walls |
| **Time** | Fall time in beats, grid, free or on the grid timing, snap, run when stopped |
| **MIDI** | MIDI in, thru, In low / In high, MIDI channel |
| **Line** | The selected line: angle, length, **ignore impacts** (the % of its impacts that play nothing; the drop still bounces), duplicate, delete. A click in the void deselects |
| **Sources** | Up to 5 more sources besides the main one (+ SOURCE). Each has its place (X, height), width or a single point, rate, density, intensity, MIDI channel (*same* = the channel of the MIDI page), notes from Scale / Play / Progression / Sequence / **one note**, octave, range, pick, mute. Drag a source (violet band) in the picture to move it |

#### Full screen, console, restart
- **FULL** (corner of the picture) shows the picture alone in the whole window: the square fills the height of a 16:9 window, with the impact console on the left and the readouts (BPM, bar, drops, lines, sources, hits, state) on the right. **EXIT** or **Esc** to leave.
- **LOG** shows / hides the console: the last 32 impacts in white (`> beat  source  line  note  velocity`). In full screen the console is always there and fills the height.
- **HQ / LITE**: LITE draws fewer layers of light (lines, drops, stars) for a slower computer.
- **RESTART** starts again from the beginning (drops cleared, notes stopped).

#### MIDI trigger
MIDI page → **TRIGGER**: **Gate** (Rain runs while the note is held), **Toggle** (each press starts / stops), **Restart** (each press starts from the beginning). **NOTE** (or *any*), **CH** (or omni), **LEARN**: the next note played sets both. The trigger note is used up (it does not make a drop).

#### Emission
- **Uniform**: anywhere between centre − width and centre + width.
- **Gauss**: most drops near the centre, fewer towards the sides (spread).
- **Center**: every drop from the same point.
- **LFO**: the emission point swings around the centre (depth) over the LFO period, in beats, synced to the project. Shapes: sine, triangle, saw, sample & hold.

**Lanes** snap the birth points to N columns.

#### Notes
The notes come from the drops, not from the lines: a drop gets its note when it is born and plays it at every impact (lines and ground). Its splits keep it too. The colour of a drop is its note; a line lights up in the colour of the note that hits it.
- **Pool**: **Scale** = the degrees of the key from the octave; **Chord** = the tones of the current chord of the progression (or of the tonic chord), and a falling drop follows the chord changes; **Sequence** = the notes of the sequence (set by a `.rain` file).
- **Pick**: **Position** = where the drop is born (low on the left, high on the right: with LFO emission the rain becomes a melody); **Random**; **Up / Down / Up-Down** = the next note of the pool for each new drop, like an arpeggio.
- **Range**: how many notes of the pool are used.
- **Note on ground** and **Note at birth** play the drop's note too.
- **Notes from**: one choice. *Scale*: the degrees of the key. *Play*: the notes held on the track's MIDI input become the chord of the rain (the lowest is the root; it stays when you release; turn **MIDI in** off if the played notes should only steer the harmony and not create drops). In Harmony this choice is *Harmony*: the last chord played in Harmony. *Progression*: the imported chords, in time with the project. *Sequence*: the imported notes.
- **RUN / STOP**: Rain starts stopped.
- **PRESETS** (top of the panel): *Presets* (Soft rain, Storm, Pinball, Cascade, Bells, LFO sweep, Drizzle, Shatter),
  *My presets* (10 slots), *Save as my preset*, *Delete my preset*, *Rename...* (type the name, Enter).
  A preset holds the sound settings and the lines, not the key, the notes source, the MIDI routing or the progression.
  Your slots are saved with the project; to have them in every project, save a REAPER preset of the FX
  (*+* → *Save preset* or *Save as default* in the FX window).

#### Staying in time
- **Fall** is measured in beats: a drop always takes the same number of beats to fall the whole height, whatever the tempo.
- The generator creates drops on its **rate** grid, synced to the project.
- **On the grid** delays every impact to the next step of the **grid** division, so the rain stays in time whatever the speed of the drops. **Free** plays the impacts exactly when they happen.
- Loops and seeks stop the waiting notes, nothing hangs.

#### MIDI in
With **MIDI in** on, each note received creates a drop that keeps this note. With Uniform emission its pitch places it between **In low** and **In high** inside the emission width; with the other emissions it falls from the emitter. Its velocity becomes the drop's intensity. **Thru** lets the played notes pass; other MIDI messages always pass.

#### Import
Run **Todoroki_Rain Import** with the track selected (Rain is added to it when missing):
- **Open a .rain file**: a Rain exported from Chorder (*Rain → Export*): lines, every setting, progression, sequence, name. Offers to set the project tempo to the Rain's tempo.
- **ChordMachineGun 2 sketch A…G**: the chords of a sketch slot become Rain's progression (with the key of ChordMachineGun 2); switches Notes from to Progression. **Beats per chord** sets the length of each chord.
- **Key of ChordMachineGun 2 / 1**: only the key and scale.

Everything (lines, progression, settings) is saved in the project. All settings are also automatable REAPER parameters.

#### .rain file
Plain text, one setting per line (`density 60`), plus `line x y length angle 0 0 0 ignore%`, `chord root beats intervals name`, `seq notes…` and one `src x y width rate density mode octave range pick note chan mute point intensity` per extra source (mode 0 scale, 1 play, 2 progression, 3 sequence, 4 one note). The same keys as the parameters of the effect.

#### Real full screen (no REAPER bars)
FULL fills the FX window. To cover the **whole screen** (no REAPER title bar, no FX window header), run the
action **Todoroki_Fullscreen** once per session (or add it to your startup actions; it needs the
js_ReaScriptAPI extension). Then FULL turns the floating FX window into a borderless window over its
monitor, and EXIT (or Esc in Harmony) puts it back.

<a id="pkg-todoroki-rain-import-lua"></a>

### Rain Import

**Main file**: `Scripts/Rain/Todoroki_Rain Import.lua`  
**Version**: 1.4 (2026-12-15)

Full documentation: see [Rain (JSFX)](#pkg-todoroki-rain-jsfx).

Companion action of the **Rain** JSFX (FX/Todoroki Rain.jsfx).
Opens a menu at the mouse:

- **Open a .rain file**: a Rain exported from the Chorder Android app (lines, settings,
  progression, sequence). Offers to set the project tempo to the Rain's tempo.
- **ChordMachineGun 2 sketch A…G**: the chords of a sketch slot become Rain's progression,
  with the key of ChordMachineGun 2.
- **ChordMachineGun 2 / 1: key only**.

Works on the first Rain or Harmony of the selected track; adds Rain when the track has neither.
In Harmony, the import goes to the Rain tab (the key is Harmony's key).

<a id="pkg-beta-chordmachinegun-2"></a>

### ChordMachineGun 2 (beta)

**Main file**: `Beta/ChordMachineGun 2/`  
**README**: `Beta/ChordMachineGun 2/Todoroki_ChordMachineGun2 README.md`

> Not published through ReaPack yet (every file is `@noindex`): install it by hand from `Beta/ChordMachineGun 2/`.

Test variant of ChordMachineGun, aimed at modern, film and game writing. It lives next to ChordMachineGun 1.x: its own files, its own window, its own settings. Nothing from 1.x is overwritten, and it is **not published through ReaPack** yet (every file is `@noindex`).

#### How to test it in REAPER
1. *Actions → Show action list → New action → Load ReaScript…*
2. Go to `todoroki-reapack\Beta\ChordMachineGun 2\` and select `Todoroki_ChordMachineGun2.lua` (select every `.lua` of the folder if you also want the actions).
3. Run **Script: Todoroki_ChordMachineGun2.lua**. The window is called "ChordMachineGun 2".

REAPER runs the files straight from the repo folder, so any later change is live at the next launch. To remove the beta, delete the actions from the action list.

Recommended: the **js_ReaScriptAPI** extension (ReaPack), for Ctrl/Alt + digits and window pinning.

#### What is new in 2.2

##### Shortcuts at a glance
| Keys | What it does |
|---|---|
| **Space** held + **1…7** | toggle the colors 7 · 9 · 11 · 13 · sus2 · sus4 · no3 (the row above the grid shows them) |
| **Space** + **0** | clear the colors |
| **Ctrl** held (Cmd on macOS) | degrees of the selected chord's scale (as before) |
| **Alt** held (Option) | neo-Riemannian PLR row (as before) |
| **Ctrl+Alt** held (**AltGr** on Swiss / French / German keyboards, Cmd+Option on macOS) | substitutions of the selected chord |
| **Tab** / **Shift+Tab** | next / previous tools page: Progressions → Detect → Modulation → Sketch → back to the grid |
| **Esc** | back to the grid when a page is open (otherwise closes the window, as before) |

On keyboards that have them, **F1…F7** (colors), **F8** (clear), **F9** (Detect), **F10** (Modulation), **F11** (Progressions) and **F12** (Sketch) still work.

##### Tools page
The **Tools** button in the header (or **Tab**) replaces the grid with four tabs.

###### Progressions
The former Wiki: for the current scale, what it sounds like, then the **Most used** and **Most beautiful** progressions in the current key.
- Each chord shows its roman numeral. Blue = outside the scale (borrowed).
- **Click** a chord to play it, **Shift+click** to insert it (colors, voice leading and channels apply as for any chord).
- **Insert** writes the whole progression at the edit cursor. **+ Sketch** copies it into the selected sketch slot.
- Roman numerals are measured from the major scale of the tonic: `bVI` is the major chord a minor sixth above the tonic, lower case is minor, `o` diminished, `+` augmented. All 21 scales have a page; the lists are an editorial selection.

###### Detect
Finds the scale of what you wrote.
- It analyses the **selected notes** in the MIDI editor, otherwise the **whole item**, otherwise the **last chords played**. Drone notes are ignored. Long notes weigh more; the lowest note, the first and the last note help to find the tonic.
- The list shows the 10 best matches with the share of notes that fit and the notes that fall outside. **Click** a result to make it the current scale.
- Several scales can fit 100% when some notes are missing (a tune without F or F# fits both A minor and A Dorian): the order then follows the tonic clues and how common the scale is.
- Action: `detect scale (apply best match)`.

###### Modulation
Ways to move from the current key to another one.
- Choose the target with the two menus, or with the quick buttons: **Dominant**, **Subdominant**, **Relative**, **Parallel**, **Up a step**, **Up ½ step**, **Mediant ↑**, **Mediant ↓**.
- Each path starts on your tonic chord and lands on the new tonic:
  - **Pivot chord**: a chord that belongs to both keys (preferably ii, IV or vi of the new key), then V7 → I.
  - **ii – V – I**: the new key's own cadence.
  - **Dominant**: straight to V7 of the new key.
  - **Backdoor** (major targets): minor iv then bVII7, a soft, cinematic arrival.
  - **Neo-Riemannian**: the shortest chain of P / L / R moves between the two tonic chords.
  - **Chromatic mediant** (targets a third away, outside the scale): direct move, the film-score shift.
- **Click** a chord to play it, **Shift+click** to insert it, **Insert** writes the whole path, **+ Sketch** keeps it.
- **Switch to that key** makes the target the current scale, so you can carry on there.

###### Sketch
Seven slots (**A…G**) to keep progressions side by side, saved in the project.
- **Click a letter** to select the slot; **+ Sketch** buttons on the other tabs add to the selected slot.
- **+ Last** adds the chord you just played (from the grid, Ctrl, Alt, substitutions, history…).
- **History** replaces the slot with the last 4 or 8 chords played.
- **Click** a chord to play it, **Shift+click** to insert it, **right-click** to move it left / right or remove it.
- **Insert** writes the slot at the edit cursor, **×** clears it.
- Chords are stored as real chords (Am, Bb7…), so they stay the same when you change the scale.

##### Next-chord hints
After every chord you play, small marks appear in the top-right corner of the grid cells that usually come next: **3 marks** = the most likely, then 2, then 1.
- The hints are learned from the progressions of the Progressions tab for the current scale (plus the general major or minor ones), so they follow the style of the scale.
- They can point to a chord outside the scale when the progressions use it (Fm after F in C major: the minor plagal).
- Turn them on / off with **next-chord hints**, to the right of the line above the grid, or with the action `toggle next-chord hints`.

##### Substitutions (Ctrl+Alt)
Hold **Ctrl+Alt** (or **AltGr**): the row above the grid shows seven chords built around the selected chord. In C major with Am selected:

| Key | Substitution | Am → | |
|---|---|---|---|
| 1 | **R** relative | C | same notes, other colour |
| 2 | **P** parallel | A | major ↔ minor |
| 3 | **V7/** secondary dominant | E7 | leads into Am |
| 4 | **subV7/** tritone substitute | Bb7 | leads into Am by a half step |
| 5 | **viio/** leading-tone diminished | G#dim | leads into Am |
| 6 | **M3** chromatic mediant | C#m | a third up, same quality: the film shift |
| 7 | **bVII7/** backdoor dominant | G7 | soft approach to Am |

- **Ctrl+Alt+1…7** plays, add **Shift** to insert. Click a cell works too.
- The grid selection does not move, so you can try all seven around the same chord.
- Actions: `substitution 1 - R - relative` … `substitution 7 - bVII7 - backdoor dominant`.

##### New actions
`substitution 1…7`, `detect scale (apply best match)`, `toggle next-chord hints`.

#### What is new in 2.1

##### Reharmonize selected notes
**Selection** menu (INSERT row): what Shift+click / Shift+digit does when notes are selected in the MIDI editor.

- **Replace** (default): each selected chord is replaced by the new chord, as before.
- **Reharmonize**: the selected notes keep their position, length, velocity and channel, and each pitch moves to the closest note of the new chord. A riff, a figure or a pad written on C becomes the same figure on F, Am, Ab…
  - Notes that were different stay different and in the same order whenever the chord allows it.
  - A bass note (below C3) follows the bass of the new chord.
  - Colors apply (with **7** on, the 7th becomes available). Drone notes do not move. Unselected notes are untouched.
  - Every selected note lands on a chord tone, so passing notes of a melody are pulled onto the chord: select the accompaniment, not the tune.

The **Wiki** became the **Progressions** tab of the Tools page (see 2.2).

#### What is new in 2

##### Colors
A row of chips under the chord name: **7 · 9 · 11 · 13 · sus2 · sus4 · no3**. They apply to *every* chord you play (grid, Ctrl row, Alt row), using the notes of the current scale. One key gives you Cmaj9, Dm9, G9… without choosing chord types.

- **7, 9, 11, 13** stack scale thirds on top of the chord.
- **sus2, sus4, no3** replace or remove the third (only one at a time). `no3` gives open fifths.
- Harsh clashes are softened for you: a b9 becomes a 9, and an 11 over a major third becomes a #11 (the Lydian sound).
- Keys: hold **Space** and press **1…7** to toggle the seven colors, **Space+0** clears them (F1…F8 also work).
- With voice leading on **auto** voices, the chord gets one voice per chord tone, so added colors are always heard. With a fixed voice count, the fifth and the root are dropped first.
- In a custom position, `9`, `11` and `13` use the active colors.

##### Chord length
**Length ×N** (INSERT row): an inserted chord lasts N grid units. Example: grid 1/4, Length ×4 = one bar. Inserting again at the same place replaces what was there.

##### Parallel-mode borrowing (modal interchange)
In the panel, **Degrees (Ctrl)** has a third option, **Parallel**: the Ctrl row then shows the chords of another mode on the *same tonic*. In C major with "C Natural Minor": Ctrl+6 = Ab, Ctrl+7 = Bb, Ctrl+4 = Fm. Choose the mode in the dropdown under the switch (any scale of the list).

##### More scales
Lydian Dominant, Mixolydian b6, Phrygian Dominant, Harmonic Major, Double Harmonic, Hungarian Minor, Dorian #4, Lydian Augmented, Whole Tone.

##### Note spelling
Seven-note scales are spelled with one letter per degree (F# next to G, never Gb next to G), in the grid, the chord names and the voices.

##### New actions
`toggle color 7th / 9th / 11th / 13th / sus2 / sus4 / no 3rd`, `clear colors`, `toggle reharmonize selected notes`.

---

Everything below works as in ChordMachineGun 1.1.

#### History
The **History** button at the top of the main window opens (or closes) a separate window.

- Every chord you play or insert becomes a button, with its actual voices (position, voice leading, channels, doublings, drone).
- An immediate repeat of the same chord is not duplicated.
- A blue bar on the left marks a chord that was inserted into an item.
- The blue label in the top right shows where the chord came from ("V of C major", "R of C"…).

Controls:
- **click** or **← →**: replay the chord exactly as it was played. **↑ ↓**: previous / next row.
- **Shift+click** or **Shift+Enter**: insert it into the MIDI editor (or replace the selected notes).
- **Del**: remove the chord. **Right-click**: menu (replay, insert, remove, clear all).
- The round button pins the window (js_ReaScriptAPI). Right-click an empty area to dock it.

Replaying from the history **does not add** to the history. The replayed chord does become the voice leading reference, so you can carry on naturally.

The history is saved in the project (last 300 chords).

#### Controllers (CC and velocity)
Three sliders at the top of the right panel.

- **CC 1 and CC 2**
  - Click the label to change the CC: Modulation, Expression, Volume, Brightness…, or **Other…** for any number.
  - By default each slider follows the same CC number coming from your controller.
- **Velocity**: the velocity of the chords you play and insert (1 to 127). When notes are replaced, they keep their original velocity.

For every slider:
- **Mouse**: drag, or use the wheel (Shift = steps of 10).
- **L** (Learn): then move any knob or fader; it will drive the slider. The learned input is shown ("← CC 21").
- **Cancel a Learn**: click **L** again, press **Esc**, or wait 10 seconds.

CCs are sent like the chords, through the virtual keyboard, to the armed track receiving it. With a split, they go to every channel used by the voices.

Your controller must be enabled as a MIDI input in REAPER's preferences.

#### Drone
One or more fixed notes played under every chord. They never move and **voice leading ignores them**: they are not part of the voicing and they are filtered out when the reference chord is analysed (keyboard, playback, item).

- **Drone** switch: turns the drone on or off.
- **Notes**: click **+** to add the scale tonic, the scale fifth, both, the root of the selected chord, the notes of the current chord, the notes selected in the MIDI editor, or type notes (`C2 G2`, `F#1`, `Bb3`, or MIDI numbers; C4 = middle C). Click a note to remove it.
- **Channel**: the drone can go to its own MIDI channel (for example another instrument), or to the default channel.
- **Hold between chords** (on by default): in preview the drone keeps sounding continuously and is never re-attacked. Off: it is played again with each chord.
- Inserted chords always get the drone notes written under them.
- When a chord voice falls on the same note and channel as the drone, the drone wins: the held note is never cut by the next chord.

Action: `toggle drone`.

#### Voice leading
Turn on **Voice leading**, then choose where the reference chord comes from. The reference chord is analysed continuously and shown in the panel (recognised name, notes, source).

- **Live** (default). The reference is, in order of priority:
  1. the chord **held on the MIDI keyboard**;
  2. during **playback**, the chord sounding under the play cursor;
  3. otherwise the most recent of the last keyboard chord and the last ChordMachineGun chord.

  As soon as you trigger a new chord in ChordMachineGun, it is voiced from that chord.
- **MIDI item**. The reference is the chord before the edit cursor in the item. When several selected chords are replaced, each one is voice-led from the previous one.

Your keyboard must be enabled as a MIDI input in REAPER's preferences. It does not need to be armed. ChordMachineGun 2's own previews (virtual keyboard) are ignored.

**Sel.** sets the selected notes as the reference. **↺** clears it.

Rules applied:
- no parallel fifths or octaves, and no direct ones in the outer voices;
- no voice overlap;
- the 7th resolves down, the leading tone rises;
- the root is preferred for doubling;
- the register follows the analysed chord.

**Inversion** chooses the bass note. **Voices**: auto (= number of notes in the reference) or 2 to 8.

#### Keys
- **← →**: change degree, **↑ ↓**: change chord type. This selects **without playing**: the chord and its voicing are displayed.
- **Enter**: play the selected chord. **Shift+Enter**: insert it.
- **+ / −**: octave.
- **Shift+← →**: move the edit cursor by one grid step.
- **1-7**: play the scale chords, **Shift+1-7**: insert them. **a-j / q-u / z-m**: single notes (as in ChordGun).
- **0** or middle click: stop all notes (including the drone).
- **Space+1…7** colors, **Space+0** clear colors, **Tab** tools pages, **Esc** back to the grid.
- **Ctrl+Alt** (AltGr) **+1…7**: substitutions.

#### Ctrl and Alt: reliable keys
With Ctrl or Alt held, REAPER does not always pass digits and arrows to the script. ChordMachineGun therefore reads the physical key state through the **js_ReaScriptAPI** extension. The numeric keypad works too.

Without the extension, a fallback decoding is tried, but it is less reliable. Clicking in the row always works.

#### Degrees of the chord's scale (Ctrl)
Hold **Ctrl** (Ctrl or Cmd on macOS). A row above the grid shows the 7 degrees of the scale whose tonic is the root of the selected chord.

Example in C major: with G selected, the row shows G Am Bm C D Em F#dim.
- **Ctrl+5** plays D.
- **Ctrl+4** plays C.
- **Ctrl+Shift+digit** (or Shift+click) inserts the chord.

The selection does not move. In blue: chords that are not in the main scale.

Scale choice, in the panel (**Degrees (Ctrl)**):
- **From chord**: major chord → major scale, minor chord → natural minor.
- **Scale type**: same type as the main scale.

Actions: `borrowed scale chord 1` … `7`.

#### Neo-Riemannian transformations (Alt)
Hold **Alt** (Option on macOS). The row shows the transformations of the selected chord's triad (a 7th chord is reduced to its triad).

| Key | Transformation | From C |
|---|---|---|
| 1 | **P** parallel | Cm |
| 2 | **L** leading-tone exchange | Em |
| 3 | **R** relative | Am |
| 4 | **N** Nebenverwandt (RLP) | Fm |
| 5 | **S** slide (LPR) | C#m |
| 6 | **H** hexatonic pole (LPL) | Abm |
| 7 | **PR** chromatic mediant | Eb |

Navigation (with **Alt** held):
- **← →**: move the focus over the 7 cells, without playing.
- **Enter** or **digit 1…7**: play the transformation. You stay on the same level.
- **↓**: go down into the focused cell. It becomes the new starting point, without playing.
- **↑**: go up one level, without playing.
- Add **Shift** to insert instead of play.
- **Click** a cell to play it. **Click** a step of the path (e.g. `C → Am → F`) to jump back to it.

You can explore suggestions of suggestions silently and only listen to what you like. The path restarts when you pick another chord in the grid.

The global `PLR 1…7` actions (window closed) play the transformation **and** go down into it, so you can chain them without seeing the row. `PLR back` goes up and plays the chord.

#### Pin the window
The pin button in the top right keeps the window on top.
- It needs the **js_ReaScriptAPI** extension (ReaPack).
- It is disabled while the window is docked.

#### Custom position
From lowest to highest, e.g. `1 5 3 13 9`.
- Tokens: `1` (or R), `2 3 4 5 6 7 9 11 13`. Without an accidental, 3/5/7/6 come from the chosen chord and the extensions (9, 11, 13) come from the scale.
- Accidentals: `b9 #9 #11 b13 b5 #5 b7 7M` (or `maj7`, `m3`).
- `+` after a token = one octave higher (e.g. `1 5+ 3`).
- With voice leading: the position is kept and the closest register is chosen.
  **Auto inversion**: also picks the closest rotation (ideal for Drop 2 / Drop 3).

#### Voices & MIDI channels
- **Bass**: *Lowest note* (voice 1 is the lowest note, whatever its function) or *Root* (separate bass voice, under the chord).
- **Split** (presets):
  - **None**: every voice on the MIDI editor channel.
  - **All**: voice 1 → channel 1, voice 2 → channel 2…
  - **Bass only**: bass → channel 1, all upper voices → channel 2.
- **Channel per voice**: click a voice's `ch …` badge to choose its channel (1 to 16, or the default channel). The split then switches to *custom*.
- **Doublings**: `+` on a voice adds an octave, a fifth, a third (chromatic or in the scale) or a free value (`7`, `-12`, `d2` = 2 scale steps). Click a chip to remove it. They work **with or without split** and go out on their voice's channel.
- **Create tracks**: one track per channel in use, fed by a MIDI send filtered on that channel (non-destructive). With *Bass only* you get 2 tracks: bass and chord.
- **Explode MIDI item**: copies each channel's notes into an item on a new track.

#### Actions
Every action starts with `Todoroki_ChordMachineGun2 …` in the action list:
scale chords and notes (as in ChordGun), `toggle voice leading`, `toggle custom position`, `toggle MIDI channel per voice` (None ↔ All), `toggle drone`, `reset voice leading reference`, `toggle voice leading source (live - item)`, `set voice leading reference from selected notes`, `explode MIDI item to voice tracks`, `borrowed scale chord 1…7`, `PLR 1…7`, `PLR back`, and the `history` window script.

---

## Drums

<a id="pkg-rs-trig-sampler-jsfx"></a>

### RS Trig Sampler (JSFX)

**Main file**: `FX/RS Trig Sampler.jsfx`  
**Version**: 1.4 (2026-10-22)  
**README**: `Scripts/RS Trig Sampler/Todoroki_RS Trig Sampler README.md`

A drum replacement sampler for REAPER, in the spirit of the sample-playback side of Slate Trigger 2.
It is written in JSFX and Lua, so there is no VST and nothing to install outside REAPER. It works in a portable REAPER on a USB stick.

Put it after your trigger tool (MIDI) on the track. One instance plays one drum element, with up to 8 samples layered in parallel (close mic + sub + room...).

#### Packages (ReaPack, repository "Todoroki")

| Package | Installs |
|---|---|
| **RS Trig Sampler** (FX) | the JSFX `RS Trig Sampler` |
| **RS Trig Kit Builder** (Scripts) | actions `Todoroki_RS Trig Kit Builder` and `Todoroki_RS Trig Rescan Library`, the page `Todoroki_RS Trig TCI Converter.html`, a demo kit, this README |

After installing, run **Todoroki_RS Trig Rescan Library** once (Actions list: search "RS Trig"). It creates the library (`<REAPER>/Data/RSampler`) and installs the demo kit.

#### The sampler

- **Load**: click an empty slot, or use LOAD / right-click. The browser opens in the folder of the slot's current sample.
  - Click folders to go down. Backspace or `..` goes up.
  - Type to search the whole library. Esc closes.
- **Drag & drop** audio files onto a slot. Several files fill the following slots.
  - Files outside `Data` work, but their path turns yellow: they will not follow the USB stick.
- **All 8 slots default to note 36 (C2)**: they play together. Change NOTE (or LEARN) per slot if needed.
- The **velocity x round robin grid** shows the last hit. Click a cell to audition that exact sample and lock the waveform view.

##### Per-slot controls

| Control | What it does |
|---|---|
| VOLUME / PAN / PITCH | Pitch ±24 semitones, Hermite interpolation |
| VOICES | Hits that may overlap on this slot (1 = mono). Older hits fade out in 6 ms |
| ATTACK / HOLD / DECAY / CURVE | Envelope applied **to the sample audio**, counted from the hit. Note length and note-off are ignored. HOLD = INF plays the whole sample. The graph shows the part of the sample that is heard |
| VELOCITY | **THRU** = incoming velocity. Any other value = target velocity: the sample is played as if hit at this velocity |
| VEL SENS | With a target: 0 % always plays the target, 100 % follows the drummer's dynamics around it (incoming minus average incoming, clipped at 127). Also scales the volume response to velocity |
| IN > PLAYED | Last incoming velocity and the velocity actually played |
| ROUND ROBIN | CYCLE (1-2-3-1...) or RANDOM (never the same twice in a row) |
| CHOKE | Group 1–8: a hit in the group fades the others (open / closed hi-hat) |
| OUTPUT | Stereo pair 1/2 ... 15/16 (set the track channel count accordingly) |
| M / S | Mute / Solo |

Example: the trigger sends 96 and you want the sample hit at 120. Set VELOCITY to 120.
- VEL SENS 0 %: every hit plays 120.
- VEL SENS 100 %: a hit at 90 plays 114, and a hit at 110 plays 127 (clipped).

All controls are automatable and MIDI-learnable (they appear in the plugin's parameter list).

##### Projects and presets

- **Projects**: the sample paths of the 8 slots are saved with the plugin state in the project and reloaded when it opens.
- **Presets**: REAPER presets store the same state.
  - To save a layered kit (e.g. "Snare - Top + Bottom + Room"), use the plugin's **+ > Save preset**. Recalling it loads all its samples at once.
- **Paths**: they are relative to `<REAPER>/Data`, so projects and presets survive a change of drive letter.

#### RS Trig Kit Builder

##### Import .tci (Slate Trigger 2)

Pick a `.tci`, then import that file only, or its whole folder tree. Pick a file at the top of your Trigger library to import everything.

- Decoding is bit-exact: it is the same audio Trigger plays, with the same velocity layers and round robins (e.g. 4 layers x 12 RR, ranges 1-30 / 31-61 / 62-92 / 93-127).
- Optional: also export every sound as a WAV (`Data/RSampler_TCI_WAV/`).
- Speed: about 2 s per stereo kit of 48 sounds.

##### TCI Converter (web page, whole library)

Open it from **RS Trig Kit Builder > Open TCI converter**. The file is `Todoroki_RS Trig TCI Converter.html`, next to the script.

1. **Source**: pick the top folder of your Trigger library, or drop it onto the page.
   - The preview shows where every kit will go (element counts, instrument folders).
2. **Output**: choose one of two modes.
   - **Write into my library folder** (Chrome / Edge): pick `<REAPER>/Data/RSampler`.
     - Kits are written in place and `_library.txt` is updated, so you only have to click RESCAN in the sampler.
     - "Skip kits that already exist" lets you resume an interrupted import.
   - **Download a ZIP** (any browser, up to ~3.9 GB per ZIP): extract it into `<REAPER>/Data`, then run **RS Trig Rescan Library**.
3. **Optional WAV export**: every sound is written as a WAV into a separate folder you pick, so the WAVs do not show up in the sampler's browser.

The page works offline from disk and nothing is uploaded. It uses the same decoder and the same organisation as the script, and produces byte-identical kits.

##### Library organisation

Every kit is written to `Data/RSampler/<Element>/<Instrument>/<name>.rsk.wav`. Library names are ignored.

- **Element**: Kick, Snare, Tom, HiHat, Cymbal, Percussion or Other. It is detected from the deepest folder or file name that names a drum: `Close Room - Guru 22x16 Kick`, `SD_...`, `T1_...`, `Toms`, `BB Snare`...
- **Instrument**: the nearest folder that is not a generic one (`Individuals`, `LO / MID / HI`, `RAW`...) and not just a drum word (`Kicks`, `02 SNARE`). Leading numbers (`01 `) are removed.
- **Name collisions** are resolved automatically:
  - First, sub-folder names are added to the file name (`LO BOTTOM`, `MID BOTTOM`).
  - If that is not enough, the instrument is tagged with its parent folder (`SNARE 1 (RAW)` / `SNARE 1 (PROCESSED)`).

Examples:

```
Trigger2 Kicks/ACKick/ACKick NRG.tci                 -> Kick/ACKick/ACKick NRG
BD Jens Bogren Signature/Kicks/1 SumoSub/Individuals/SumoSub 52.tci
                                                      -> Kick/SumoSub/SumoSub 52
Perfect Drums/03 RACK TOM 1/02 TAMA STARCLASSIC 10/T1_TAMA STARCLASSIC 10_DIR.tci
                                                      -> Tom/TAMA STARCLASSIC 10/T1_TAMA STARCLASSIC 10_DIR
Fatal Snares/01 RAW/01 SNARE 1/01 LO/BOTTOM.tci       -> Snare/SNARE 1 (RAW)/LO BOTTOM
```

##### Build kits from WAV folders

Recognised names:

- `Snare_V01_RR1.wav`, `Snare v3 rr2.wav`, `Kick_Vel10.wav`.
- `metal_snare_025_01.wav`: two trailing numbers are read as velocity then round robin.
- When velocity numbers are real MIDI values (025, 050, ... 127), they become the layer ranges. Plain indexes spread the layers over 1-127.
- Files without tags: you choose layers sorted by attack level, layers by name, round robins, or one kit per file.

##### Other actions

- **Unpack a kit**: writes one WAV per layer / round robin to `Data/RSampler_Unpacked/<kit>/`.
- **Rescan library**: run it after adding or removing files by hand, then click RESCAN in the sampler.
  - A JSFX cannot list folders by itself, so the sampler reads `Data/RSampler/_library.txt`.

#### Notes

- **Memory**: a stereo kit of 4 x 12 sounds is about 2 min 30 of audio, i.e. ~110 MB of RAM per loaded slot.
  - A recent REAPER (7.x) lets a slot hold about 3 min of stereo. Older versions show "File truncated".
- **Loading during playback**: loading a big kit while playing can cause a short dropout. Load kits while stopped.
- **TCI v2 files**: files starting with `TRIGGER COMPRESSED INSTRUMENT 2` (Slate factory libraries: Trigger2 Kicks / Snares / Toms / Deluxe) use a different format that cannot be read. They are listed as `SKIP` / unsupported, not as errors.
- **Trigger Instrument Editor gain**: the editor applies a gain to every sound of a multi-sound .tci (normalisation). Imported kits keep that level, like Trigger.
- **Clicks**: avoided by a 4 ms fade at the end of every sample, and by fades when a voice is stolen, choked or limited by VOICES.

#### .rsk.wav format

A standard 32-bit float WAV. Its first values are a header:

```
-7337.25, 1, channels, layers, header length,
  per layer: vel lo, vel hi, RR count,
    per RR: offset (frames), length (frames)
```

All samples follow, concatenated.

<a id="pkg-todoroki-rs-trig-kit-builder-lua"></a>

### RS Trig Kit Builder

**Main file**: `Scripts/RS Trig Sampler/Todoroki_RS Trig Kit Builder.lua`  
**Version**: 1.6 (2026-12-19)

Full documentation: see [RS Trig Sampler (JSFX)](#pkg-rs-trig-sampler-jsfx).

Companion script of the **RS Trig Sampler** JSFX (install both packages).

- Import .tci files from a Slate Trigger 2 library (one file or a whole folder tree)
- Build multi-velocity / round-robin kits from WAV folders
- Everything lands in `<REAPER>/Data/RSampler`, sorted as Element / Instrument
- "RS Trig Rescan Library" refreshes the list shown in the sampler's browser
- "Todoroki_RS Trig TCI Converter.html" (menu: Open TCI converter) does the same TCI import from a web
  browser, handy for a whole library folder

Pure Lua, no extension required (portable REAPER friendly).

---

## Sampling (building instruments)

<a id="pkg-todoroki-sampling-01-regions-creator-lua"></a>

### Sampling 01: Regions Creator

**Main file**: `Scripts/Todoroki_Sampling_01_Regions_Creator.lua`  
**Version**: 1.0 (2026-10-20)

Creates the regions and a MIDI track to record samples.

<a id="pkg-todoroki-sampling-02-session-cleaner-lua"></a>

### Sampling 02: Session Cleaner

**Main file**: `Scripts/Todoroki_Sampling_02_Session_Cleaner.lua`  
**Version**: 1.0 (2026-10-20)

Deletes the regions and markers whose name starts with "/".

<a id="pkg-todoroki-sampling-03-loops-creator-lua"></a>

### Sampling 03: Loops Creator

**Main file**: `Scripts/Todoroki_Sampling_03_Loops_Creator.lua`  
**Version**: 1.0 (2026-10-20)

Creates a seamless loop on each sample.

<a id="pkg-todoroki-sampling-04-select-regions-to-export-lua"></a>

### Sampling 04: Select Regions to export

**Main file**: `Scripts/Todoroki_Sampling_04_Select_Regions_to_export.lua`  
**Version**: 1.0 (2026-10-20)

Exports every region except those whose name starts with "#".

<a id="pkg-todoroki-sampling-05-reaper-to-ds-py"></a>

### Sampling 05: Reaper To DecentSampler (Python)

**Main file**: `Python Utilities/Todoroki_Sampling_05_Reaper_To_DS.py`  
**Version**: 1.0 (2026-10-20)

Creates a DecentSampler library from the samples exported from REAPER.
External tool: run it with Python, outside REAPER.

<a id="pkg-todoroki-sampling-05-reaper-to-kontakt-py"></a>

### Sampling 05: Reaper To Kontakt (Python)

**Main file**: `Python Utilities/Todoroki_Sampling_05_Reaper_To_Kontakt.py`  
**Version**: 1.0 (2026-10-20)

Renames and sorts the samples exported from REAPER for Kontakt.
External tool: run it with Python, outside REAPER.

---

## Effects

<a id="pkg-todoroki-ds-8-distortion-compressor-jsfx"></a>

### DS-8 Distortion Compressor (JSFX)

**Main file**: `FX/Todoroki_DS-8 Distortion Compressor.jsfx`  
**Version**: 1.4 (2026-12-08)

Character compressor modelled on the behaviour of the Empirical Labs Distressor (EL8 / EL8-X),
built as an ear-training tool to learn to hear compression.

- Attack 50 us .. 30 ms, Release 50 ms .. 3.5 s (up to ~20 s, program dependent, in 10:1 Opto)
- Ratios 1:1, 2:1 (+15 dB soft knee), 3:1, 4:1, 6:1, 10:1 Opto, 20:1, Nuke
- Detector: HP (100 Hz, 6 dB/oct), Band emphasis (+12 dB @ 6 kHz), Stereo link, external sidechain (3/4)
- Audio: Dist 2 (tube, 2nd harm.), Dist 3 (tape, 3rd harm.), HP (80 Hz, 18 dB/oct), British mode
- Fixed internal threshold: drive with INPUT, compensate with OUTPUT (like the hardware)
- LED gain-reduction meter and exact value readouts under every knob
- MATCH: automatic loudness compensation for level-matched bypass comparison

Mouse: drag knobs (Shift = fine), wheel, double-click = reset. Click ratio / mode buttons.

---

## Tools

<a id="pkg-todoroki-param-sweep-lua"></a>

### Param Sweep

**Main file**: `Scripts/Param Sweep/Todoroki_Param Sweep.lua`  
**Version**: 1.1 (2026-11-04)

Automates the variation of one or more FX parameters and creates one region per step,
ready to be rendered with the `$region` pattern.

1. Set a **time selection** (the passage replayed for each step: test signal, loop, MIDI item…).
2. Run the script, then **move the parameters** to analyse in the plugin windows
   (or click *Scan* to detect every parameter changed since launch).
3. **Continue**: for each parameter enter `steps min% max%` (e.g. `10 0 100`),
   whether the parameters **interact**, and the **tail** (silence after each step).

- No interaction: 10 + 10 steps = 20 regions (the other parameters stay at their initial value).
- Interaction: 10 × 10 = 100 regions (every combination).

The script inserts space after the time selection, duplicates its content for each step,
writes the automation (square points, slightly before each step), creates the regions,
writes a CSV (region → values) next to the project and can prepare the render (`$region`).
Everything is in a single undo.

#### → Parametric NAM

Instead of a grid (which grows exponentially with the number of knobs), this mode picks a
small set of settings with optimal experimental design: an optimized Latin hypercube over the
continuous knobs, balanced switch positions, the corners of the knob space, a center point and
held-out validation settings. Use the short reamp signal of `namp input` as the time selection.

For each parameter enter `min% max%` (knob) or `pos N` (switch / selector with N positions).
Regions are named `<Model> T007 Drive=6.5 Tone=3 Boost=on` (T = training, V = validation;
knob values on a 0–10 scale = normalized parameter × 10). A `<Model>_namp.json` manifest is
written next to the project. Render, then run `namp import-reaper <manifest> --project <dir>`.

Hardware: automate a ReaControlMIDI (CC) or ReaInsert parameter the same way.
Track FX and master FX only (not take FX, input FX or containers).

<a id="pkg-todoroki-zleq2-curve-import-lua"></a>

### ZLEQ2 Curve Import

**Main file**: `Scripts/Todoroki_ZLEQ2 Curve Import.lua`  
**Version**: 1.0 (2026-10-29)

Reads a curve and turns it into bands for **ZL Equalizer 2** (ZL Audio).

Accepted files:
- **AutoEQ**: ParametricEQ.txt (filters taken as they are), GraphicEQ.txt, AutoEQ CSV
  (equalization / error_smoothed / raw + target columns)
- **Open Sound Meter**: CSV, TXT or FRD export of a measurement (frequency, magnitude, phase, coherence)
- Any simple "frequency, dB" CSV / TXT (REW, etc.)

For a curve (CSV, measurement), the script computes the bands (Peak + shelves) that reproduce
the correction: number of bands, frequency range, max boost / cut / Q, smoothing, target slope.
A measurement is inverted (correction = average level - measurement), weighted by the OSM coherence.

Outputs (pick any, can be combined):
- **A**: applies the bands to the ZL Equalizer 2 of the selected track (or of the ZL FX window
  in front; offers to add it if missing). Preamp -> Output Gain.
- **C**: copies the bands to the clipboard in ZL format: right-click in ZL > Paste.
  A _ZLEQ2_bands.xml file is also written next to the source file.
- **M**: writes the curve (measurement or target) as an EQ Match target in
  ZL Audio/ZL Equalizer 2/Match Presets (EQ Match > Target: Preset).

<a id="pkg-todoroki-analog-obsession-catalogue-lua"></a>

### Analog Obsession Catalogue

**Main file**: `Scripts/Analog Obsession Catalogue/Todoroki_Analog Obsession Catalogue.lua`  
**Version**: 1.0 (2026-12-24)

Opens, in your web browser, a filterable catalogue of all the free Analog Obsession plugins
(62 plugins + 6 bundles, as listed on analogobsession.com), with the screenshot of each one.

- Filter by category (EQ, dynamics, colour / preamp / saturation, channel strip, bundles),
  sub-type (Vari-Mu, FET, opto, diode bridge, Baxandall, Pultec, tape...) and use
  (vocals, drums, bass, guitar, keys, bus, master)
- Search by plugin or by hardware name (1176, Neve, Pultec, Fairchild...)
- Each card: hardware equivalent, why that hardware is famous, where to use it, sources
  and the Patreon download link
- Every hardware equivalent is tagged by reliability: stated by the developer, identified by
  the press, identified by the community, or original design / not stated

Works offline (only the web fonts need a connection). Screenshots (c) Analog Obsession.

<a id="pkg-todoroki-network-sync-eel"></a>

### Network Sync

**Main file**: `Scripts/Network Sync/Todoroki_Network Sync.eel`  
**Version**: 0.15 (2026-12-29)

Links several REAPERs over the local network. Press play, jump or set a loop on any machine and
the others follow. Positions travel in beats, not in seconds. No extension needed.

#### Setup

- Run the script on one machine and leave the server IP empty: it is the server.
- Run it on the others and type the server's local IP (for example 192.168.1.20).
- Allow REAPER in the server's firewall (TCP port 9234). Closing the window stops the sync (HIDE does not).
- Use the same version of the script and the same tempo map on every machine.
- Turn off smooth seek in REAPER's preferences, or jumps wait for the end of the bar.

#### Songs and parts

A region that contains other regions is a song; the regions inside it are its parts. A client
with no region in its project shows the server's list.

- When stopped, click a row to select it: every machine goes there. Double click also plays.
- During playback, selecting a region changes nothing.
- LOOP: loops that song or part on every machine. Click again to turn repeat off.
- Space, or the PLAY / STOP button: starts and stops playback.

#### Tablet or phone

- Connect it to the same network and open http://SERVER-IP:9235 in its browser (for example
  http://192.168.1.20:9235). The port is always the script's port + 1.
- Allow that port in the server's firewall too (TCP 9235).
- It shows the songs and parts of the server's project. Tap to select, LOOP, PLAY / STOP, pre-roll:
  same rules as in the window, and every machine follows.
- Several tablets can be used together. Set TABLET = 0 in the script to turn this off.
- Turn off the tablet's automatic lock for a show.

#### Pre-roll

- 0, 4, 8 or USER: number of beats (quarter notes) played before the selected region.
- The edit cursor is placed that far ahead, so REAPER's own play button uses the pre-roll too.
- Click USER once to select it, again to type a number, then Enter.
- There is no pre-roll before the start of the project.

#### Auto rec (off by default)

- With AUTO REC on, this machine starts recording when play is pressed on another machine or on the
  tablet. Pressing play on this machine only plays. Stop on any machine ends the recording.
- At least one track must be armed, otherwise it only plays.
- Connecting while the others are already playing does not start a recording.
- A recording cannot be re-aligned once started. Its offset with the leader is measured and
  corrected on the next takes: do two or three short test takes first.
- While recording, a pause, jump or loop made elsewhere is ignored.

#### Listen alone (off by default)

- The LISTEN ALONE button appears when AUTO REC is on, and only works with it.
- With LISTEN ALONE on, pressing play here while everything is stopped only plays on this machine.
  Nothing is sent until you stop. Recording from here, and stopping a common playback, are still sent.
- If someone presses play on another machine meanwhile, this machine stops listening and follows.

#### Rec tracks

- The REC TRACKS button appears when AUTO REC is on. It opens the track list: click the tracks that AUTO REC has to arm. Saved in the project.
- They are armed while AUTO REC is on, and disarmed while you listen from this machine (play pressed
  here), then armed again at stop or when a recording is started from another machine.
- With no track chosen, the script never touches the record arm buttons.

#### Window

- DOCK docks or undocks the window. HIDE closes it but the sync goes on. To get it back, run the
  action "Todoroki_Network Sync show-hide" (give it a shortcut or a toolbar button).
- A hidden window comes back by itself if the connection is lost while the transport is stopped.
- Closing the window still stops the sync.

#### Take notes

- AUTO REC also starts Take Notes, and stops it when you turn AUTO REC off. A small form opens at each
  recording: comment the section being played, or the whole take. At stop: KEEP, REJECT (muted, can be
  kept again) or DELETE (items and audio files erased, no undo).
- VIEW NOTES opens the grid: one tab per song, one column per section, one row per lane. Click a take to
  listen to it, keep, reject or delete it. Double click a section or a take to comment it.
- In the grid, POPUP: OFF names the takes without showing the form. TURN OFF stops Take Notes, also for the
  next times AUTO REC is turned on, until you press VIEW NOTES.
- Answers and comments go to the same take on every machine that runs Take Notes. All of them, and the
  server, need version 0.15. Without AUTO REC, run Take Notes from the action list.
- While Take Notes runs, REAPER's own "save / delete new files" window is off. It is put back when Take
  Notes stops. This needs REAPER 7.74 or the SWS extension, else turn it off in the preferences.

#### Project sync (off by default)

- PROJECT SYNC copies the tempo map and the regions between the machines where it is on. It has to
  be on at the server too.
- When a client turns it on (or reconnects), its tempo map and regions are REPLACED by the
  server's. After that, a change made on any machine goes to all the others.
- Changing the tempo can move or stretch items, depending on the timebase of each project.
- Received changes are undo points. An undo is a change like any other: it is sent too.
- It turns itself off when you switch to another project. Changes wait for the end of a recording.
- Markers, items, tracks and effects are not copied.

#### MIDI learn

- Turn on LEARN, click a region, a LOOP button, PLAY or a pre-roll button, then press a pad or
  move a control (note, CC or program change). Right click removes the assignment.
- Turn LEARN off to use the assignments. MIDI follows the same rules as the mouse.
- The controller must be enabled in REAPER's MIDI inputs (input or control).
- Region assignments are saved in the project (save it) and follow the region number. The other
  ones are saved on the computer.

#### Good to know

- The other machines start slightly late, then align within a second or two.
- Recording is only started remotely where AUTO REC is on. A recording machine ignores jumps and loops, but follows stop.
- Audio, items, tracks and effects are not transmitted. There is no password: use it on a trusted network.

<a id="pkg-todoroki-osc-markers-curves-lua"></a>

### OSC Markers + Curves

**Main file**: `Scripts/OSC Markers Curves/Todoroki_OSC Markers Curves.lua`  
**Version**: 0.1 (2026-12-26)

Sends OSC messages (UDP) from the REAPER timeline to one or several devices: mixing consoles,
lighting, video, other software. No extension needed. First version: try it with your own
devices before using it in a show.

#### Setup

- Run the script, then add each device with the Devices button: a name, its IP and its UDP port.
  The first device of the list is the default one.
- Keep the window open: closing it stops sending.
- The device list is saved on the computer, not in the project.

#### Markers

The marker name is the message. It is sent when playback reaches the marker.

    OSC /address 1                             default device
    OSC@lights /address 1                      a named device
    OSC@desk,lights /address 1                 several devices
    OSC@all /address 1                         every device
    OSC@192.168.0.20:9000 /address 1           a raw address
    OSC@desk /a 1 ; /b 2 ; @lights /c "text"   several messages

In the last example, the @ before an address applies to that address alone.

#### Curves

New curve creates a track with an automation envelope. The track name is the message, with a range:

    OSC@desk /address {min..max}               0 % = min, 100 % = max
    OSC@desk /address {min..max,floor}         floor is sent at 0 %

- About 30 values per second at most, only when the value changes.
- Every curve sends its value when playback starts or jumps.
- When stopped, curves send nothing unless "Curves when stopped" is on.
- Mute the track to stop its curve.

#### Types

- 12 is an integer, 12.0 a float, "12" or a word a string, true / false OSC booleans.
- i:12, f:12 and s:12 force the type.
- {0..100} sends integers, {0.0..1.0} sends floats.

#### Good to know

- Jumping over markers does not fire them.
- Check looks for mistakes in the markers and curves. Test sends a message right away.
- It only sends: replies from the devices are not read.
- Windows: the packets are sent by a small PowerShell helper, which an antivirus may block.
- macOS: allow REAPER to access the local network if asked.

<a id="pkg-todoroki-portable-backup-lua"></a>

### Portable Backup

**Main file**: `Scripts/Portable Backup/Todoroki_Portable Backup.lua`  
**Version**: 1.1 (2026-10-28)  
**README**: `Scripts/Portable Backup/Todoroki_Portable README.md`

Save, restore, clean and clear the configuration of a **portable REAPER on Windows**.
It replaces the old `backup_reaper.bat`, `save_reaper.bat` and `restore_reaper.bat`, and reads their backups.

#### Actions

| Action | What it does |
|---|---|
| **Todoroki_Portable Backup** | Pick the items to save (**All** is selected by default) and the destination |
| **Todoroki_Portable Restore** | Pick a backup and the items to bring back. REAPER closes, files are copied back, REAPER relaunches |
| **Todoroki_Portable Clean backups** | Delete old backups (nothing selected by default, confirmation required) |
| **Todoroki_Portable Clear user data** | Empty your personal data so the next person gets a clean REAPER |

Copies run in a PowerShell window with robocopy, so REAPER never freezes. `Enter` runs, `Esc` closes.

#### Items

- **REAPER**: every `*.ini` at the root, then ColorThemes, Data, Effects, FXChains, KeyMaps, LangPack, MenuSets,
  presets, ProjectTemplates, ReaPack, Scripts, TrackTemplates, User, UserPlugins
- **Todoroki data**: RefLab references (`Data/references`) and the RS Trig library
  (`Data/RSampler`, `Data/RSampler_TCI_WAV`, `Data/RSampler_Unpacked`).
  These stay separate from the "Data" item, so a big sample library can be left out
- **Plugin User folders**: Neural Amp Modeler, Vital, Decent Sampler.
  Default locations are `<drive>\NAM`, `<drive>\Vital`, `<drive>\DS` (drive of the REAPER folder).
  Change them with **Folders...** (each folder must contain `User`)

Items missing from the install (or from the backup) are greyed out.

#### Destinations

| Choice | Folder |
|---|---|
| Temporary | `%TEMP%\REAPER_Backup_<date>`: quick round trip around an update |
| Archive | `<drive>\REAPER_Saves\REAPER_Save_<date>` (changeable with **Folders...**) |
| Custom folder | `<your folder>\REAPER_Save_<date>` |

Each backup gets a `Todoroki_Portable.manifest` file (date, REAPER version, items).

#### Updating REAPER

1. **Todoroki_Portable Backup**, Temporary, tick **Close REAPER before copying** (catches unsaved preferences)
2. Install the new REAPER over the portable folder
3. Start REAPER, run **Todoroki_Portable Restore** (the last backup is preselected), restore

#### Sharing the portable REAPER (Clear user data)

1. Arriving: **Todoroki_Portable Restore** with your own backup (shortcuts, samples, presets...)
2. Leaving: **Todoroki_Portable Clear user data**. A copy is saved to the archive first (on by default),
   REAPER closes, your data is emptied, REAPER relaunches clean
3. The next person does the same with their own backup

What is cleared (all ticked by default): settings and shortcuts (`*.ini`), ColorThemes, Data, FXChains, KeyMaps,
MenuSets, presets, templates, User, RefLab references, RS Trig library, plugin User folders.

Installed tools (Effects, LangPack, ReaPack, Scripts, UserPlugins) are **not** ticked by default, so ReaPack packages
and extensions stay installed. Tick them for a fully empty REAPER.

Always kept, whatever is ticked:
- `reaper.ini` is reset to an empty file instead of deleted (REAPER stays in portable mode)
- the ReaPack extension (`UserPlugins/reaper_reapack*`) and these Todoroki_Portable scripts
- script registrations in `reaper-kb.ini` (shortcuts and custom actions are removed), so the actions stay in the Actions list
- if the copy fails, nothing is deleted

After a clear, Restore no longer preselects your backup.

#### Toolbar icons

On first run, the icons are copied into `Data/toolbar_icons` (with `150` and `200` versions for HiDPI):
`Todoroki_Portable Backup.png`, `Todoroki_Portable Restore.png`, `Todoroki_Portable Clean backups.png`,
`Todoroki_Portable Clear user data.png`.
Right-click a toolbar > Customize toolbar > Add the action > Icon.

Optional: with **js_ReaScriptAPI** installed, folders are picked with the Windows folder browser.

<a id="pkg-todoroki-fxlister-fx-param-idx-lister-lua"></a>

### FX Param_idx Lister

**Main file**: `Scripts/Todoroki_FXLISTER_FX Param_idx_Lister.lua`  
**Version**: 1.0 (2026-10-20)

> Use it with **FX Lua Creator**: the list printed in the console is pasted into the Python tool.

Lists the parameters of a plugin and their indexes.

<a id="pkg-todoroki-fxlist-fx-lua-creator-py"></a>

### FX Lua Creator (Python)

**Main file**: `Python Utilities/Todoroki_FXLIST_FX_lua_Creator.py`  
**Version**: 1.2 (2026-10-20)

Creates toggle actions (for the toolbar) from the parameters of a plugin.
External tool: run it with Python, outside REAPER.

---

## Other scripts

<a id="pkg-todoroki-harmony-bridge-lua"></a>

### Harmony Bridge

**Main file**: `Scripts/Harmony/Todoroki_Harmony Bridge.lua`  
**Version**: 1.0 (2026-12-15)  
**README**: `Scripts/Harmony/Todoroki_Harmony README.md`

ChordMachineGun 2 as a JSFX (`FX/Todoroki Harmony.jsfx`): it sits on the track, sends MIDI, and keeps
the voicing engine, the MIDI channels and the doublings of ChordMachineGun 2 unchanged.
No synth inside: put an instrument (or several, one per channel) after it.

There are no Ctrl / Alt / Shift / Space combinations any more: every function is a button or a tab.

#### Install

One file, nothing else: copy `Todoroki Harmony.jsfx` into REAPER's `Effects` folder
(*Options → Show REAPER resource path*), then in the FX browser press **F5**. Or ReaPack → *Todoroki Harmony*. Add **JS: Harmony** to a track, arm the track for MIDI input
(and turn on monitoring) to play it from a keyboard.

#### The PLAY page (like the Play screen of Chorder)

- **Header**: key, scale, octave (− / +, keypad * and /), **STOP**. **PLAY | RAIN** tabs.
- **Chord**: name, function and notes of the last chord.
- **Colors**: 7 9 11 13 sus2 sus4 no3, on every chord (sus2 / sus4 / no3 are exclusive). `x` clears.
- **HOLD** (on: the chord sounds until the next one, as in ChordMachineGun 2; off: it stops when you
  release the pad or the keys), **SMOOTH** (voice leading: each chord moves as little as possible from the last one), **BASS ROOT**, **DRONE**, **STOP**.
- **Degrees**: one pad per degree. Click = play. **Long press or right click = variants**: every chord type
  of the degree, the colors and the inversion. Purple pads are outside the key.
- **Borrowed** (from the chord / scale type / parallel), **PLR** (CHAIN: each PLR chord played becomes the
  new origin; BACK), **Substitutions**: rows of pads that follow the last chord.

#### Keys (window focused)

| Key | Action |
|---|---|
| 1 … 7 (top row or numeric keypad) | play the degree |
| 0 | stop |
| + / − (keypad) | the **next** chord is voiced moving **up** / **down**: its upper voices rise (or fall), the top voice leading, while the bass stays free (contrary motion welcome). The classical rules still hold: no parallel fifths or octaves, no crossing, the leading tone and the seventh resolve. Works with or without SMOOTH (the next chord starts from the last one). "NEXT CHORD: VOICES UP" shows under the chord; press the same key again to cancel |
| * / / (keypad), = / _ | octave |
| ← → | select the degree (no sound) |
| ↑ ↓ | chord type of the degree (no sound) |
| Esc | close the variants |
| Enter | play the selected chord |
| Tab | PLAY / RAIN |

#### Panel (right, scrolls with the wheel)

- **MIDI OUT**: CHORDS SENT / MUTED (muted: only Rain plays, Harmony still drives it), default channel,
  velocity (also a slider, automatable). Also CHORDS OUT on the PLAY page.
- **MIDI KEYBOARD**
  - *Play chords*: a chord played on the keyboard is recognised (C E G, Eb G C, D F A C…), then played again
    exactly as if its degree had been pressed: position, voice leading, bass, channels per voice,
    doublings, drone. Chords outside the key are played as recognised. Your own notes are not passed
    through (turn on **THRU** to hear them as well). **LATCH**: the chord keeps sounding after the keys are released.
  - *Reference*: the chord held on the keyboard becomes the voice-leading reference; notes pass through.
- **CONTROLLERS**: two CC faders (CC 1 and CC 11 by default, `CC` changes the number, `L` learns from a
  controller). The faders are sliders of the JSFX: automate them with envelopes.
- **DRONE**: ON, HOLD, channel; type the notes (`C2 G2`, `F#1`, `Bb-1` or MIDI numbers) then Enter, or `+`
  (tonic, fifth, both, notes of the current chord, clear).
- **VOICE LEADING**: ON, number of voices (auto…8), `R` resets the reference. The reference shown is the
  last chord or the MIDI keyboard.
- **BORROW ROW**: from the chord, scale type, parallel.
- **POSITION**: custom positions (low → high: `1 5 3 7`, `3 5 7 9`, `R`, `+` = octave up), presets,
  auto inversion.
- **ADD VOICES**: notes added to every chord, by chord tone: *Bass -8va*, *Root below* (the root under
  the chord), *Root / 3rd / 5th / 7th +8va* (that chord tone one octave above), *Top +8va*. They also apply to
  the chords played on the MIDI keyboard (Play chords), on the channel of the voice they double.
- **VOICES & MIDI CHANNELS** — the "split":
  - BASS: lowest note or root in the bass (bass root adds the root under the voicing).
  - SPLIT: none (every voice on MIDI OUT), all (voice 1 → first channel, voice 2 → next…), bass only
    (bass → first channel, upper voices → the next one).
  - One line per voice, as in ChordMachineGun 2: click its channel to choose one (the split becomes *custom*),
    `+` adds doublings (octaves, chromatic intervals, scale intervals, *Custom...*: semitones like `7` / `-12`
    or scale steps like `d2`, then Enter; *Clear this voice's doublings*), click a doubling (x) to remove it,
    `clear` removes them all. Doublings also apply to chords played on the MIDI keyboard (Play chords).

#### Rain inside Harmony

The RAIN tab is the Rain JSFX. It starts stopped: **RUN / STOP** at the top of its panel (it runs while
REAPER plays, or all the time with *Run when stopped*). It plays on **channel 2** by default (MIDI page),
so give it its own instrument. **Notes from** (NOTES page): *Scale* (the key of Harmony), *Harmony* (the last
chord played in Harmony: pads, keys, or a chord played on the MIDI keyboard), *Progression*, *Sequence*. The keys of the keyboard do not make drops
(turn on *Keys make drops* for that).

Up to 5 more sources (SOURCES page), each with its own notes (or one fixed note) and MIDI channel.
**FULL** (corner of the picture) shows Rain, Pendulum or Orbit alone in the whole window (16:9: console on the
left, readouts on the right; Esc to leave); **LOG** shows the white impact console; **RESTART** starts again.
Each of the three can be started / stopped / restarted from a MIDI note (MIDI page → TRIGGER, with LEARN);
those notes are checked first and do not play chords.

#### Tabs

**PLAY · PROGRESSIONS · MODULATION · SKETCH · HISTORY · RAIN · PENDULUM · ORBIT** (Tab cycles through them).

**PENDULUM** and **ORBIT** are the Pendulum and Orbit JSFX (see their README), on channels 3 and 4, following
Harmony's last chord (*Notes from: Harmony*).

- **PROGRESSIONS**: the progressions of the current scale, from ChordMachineGun 2's library (most used, most
  beautiful), in the current key. Click a chord to hear it (voicing, colors and voice leading apply).
  **+ SKETCH** copies the progression into the selected sketch slot, **INSERT** writes it at the edit cursor.
- **MODULATION**: from your key to any key (or one of the usual targets: dominant, subdominant, relative,
  parallel, up a step, up a half step, mediants). Each path starts on your tonic chord and lands on the new
  one: pivot chords, ii-V-I, dominant, backdoor, neo-Riemannian chain, chromatic mediant.
  **SWITCH TO THAT KEY** changes the key.
- **SKETCH**: 7 slots (A-G) of up to 16 chords. **+ LAST** adds the chord you just played, **HISTORY** replaces
  the slot with the last 4 or 8 chords played; right click a chord to move or remove it.
- **HISTORY**: every chord played, newest first. Click to play it again exactly (same notes and channels).
  The last 8 are also at the bottom of the PLAY page.
- **Next-chord hints**: after a chord, the degree pads show 1, 2, 3 on the chords that usually follow it
  (learnt from the progressions of the scale); "-> G7" when the suggested type is not the one on the pad.
  On / off in the panel.

#### Writing chords into REAPER: the Harmony Bridge

A JSFX cannot write MIDI items, so run the action **Todoroki_Harmony Bridge** once (it stays in the background;
run it again to stop it). The panel shows whether it is running.

- **Drag and drop**: press a chord (pad, row, chip, history) or the name of a progression or the `::` of a
  sketch, drag it out of Harmony's window and release it over a track: the chords are written where you
  release (snapped to the grid when snapping is on), into the MIDI item under the mouse or into a new one.
- **INSERT** (progressions, modulation, sketch, history, *INSERT LAST* in the panel): at the edit cursor, into the
  MIDI item open in the MIDI editor, otherwise into a new item on the selected track; the edit cursor moves to
  the end so the next INSERT follows.
- **CHORD LENGTH** (panel): length of each chord written, in beats.

The notes written are exactly the notes Harmony plays: voicing, voice leading, channels per voice,
doublings, added voices, drone.

#### Real full screen (no REAPER bars)
FULL fills the FX window. To cover the **whole screen** (no REAPER title bar, no FX window header), run the
action **Todoroki_Fullscreen** once per session (or add it to your startup actions; it needs the
js_ReaScriptAPI extension). Then FULL turns the floating FX window into a borderless window over its
monitor, and EXIT (or Esc in Harmony) puts it back.

<a id="pkg-todoroki-fullscreen-lua"></a>

### Todoroki Fullscreen

**Main file**: `Scripts/Visuals/Todoroki_Fullscreen.lua`  
**Version**: 1.0 (2026-12-15)

Without this script, FULL fills the FX window only. With it running, FULL also turns the floating
FX window into a borderless window over the whole monitor it is on (16:9 or any size), hiding the
title bar and the preset bar of REAPER's FX window. EXIT (or Esc in Harmony) restores the window.

Needs the js_ReaScriptAPI extension (ReaPack). Works with the FX window floating (if the FX is
only in an FX chain, the script floats it). Run it once per session (or add it to your startup
actions). Run it again to stop it.

---

## Other effects

<a id="pkg-todoroki-orbit-jsfx"></a>

### Orbit

**Main file**: `FX/Todoroki Orbit.jsfx`  
**Version**: 1.4 (2026-12-15)

Orbs turn around one centre; rays from the centre play the note of each orb that crosses them.
Each orb is one note of the pool: the scale, the chord held on the MIDI input, the progression
or the sequence. Speed in beats (follows the tempo), spread (each next orb faster), offset (each next
orb later in its cycle), per-orb speed, phase, note and mute, lines you place and resize,
grid, velocity by speed. MIDI out only: put an instrument after it. Also inside Harmony.

<a id="pkg-todoroki-pendulum-jsfx"></a>

### Pendulum

**Main file**: `FX/Todoroki Pendulum.jsfx`  
**Version**: 1.4 (2026-12-15)

Orbs hang from one pivot and swing; lines across the half circle play the note of each orb that crosses them.
Each orb is one note of the pool: the scale, the chord held on the MIDI input, the progression
or the sequence. Speed in beats (follows the tempo), spread (each next orb faster), offset (each next
orb later in its cycle), per-orb speed, phase, note and mute, lines you place and resize,
grid, velocity by speed. MIDI out only: put an instrument after it. Also inside Harmony.

---

## Extras (not installed by ReaPack)

- `Stream Deck/Todoroki RefLab.streamDeckIconPack`: Stream Deck icon pack for the RefLab actions (sources in `Stream Deck/com.todoroki.reflab.sdIconPack/`).
- `Scripts/RS Trig Sampler/Todoroki_RS Trig TCI Converter.html`: Web page (Chrome / Edge) that converts a whole Slate Trigger 2 library; installed with RS Trig Kit Builder.
- `AIDE-MEMOIRE.txt`: Repository rules: where to put files, header template, how to publish an update.

