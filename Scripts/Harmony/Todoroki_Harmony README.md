# Harmony

Play whole chords from one key or one click, with voicing, voice leading and one MIDI channel per voice, in a
plugin that sits on the track. Harmony also contains three generators that follow your chords: **Rain**,
**Pendulum** and **Orbit**.

Harmony makes no sound: it only sends MIDI. Put an instrument after it.

![Harmony, PLAY page](../../screenshots/harmony-play.png)

Inspired by ChordMachineGun, itself based on ChordGun by pandabot / Ben Johnson (MIT license, see `LICENSE.md`).

## Contents

1. Quick start
2. The window
3. PLAY page
4. Panel: MIDI, VOICING, VOICES
5. Keyboard shortcuts
6. PROGRESSIONS, MODULATION, SKETCH, HISTORY
7. Writing chords into REAPER
8. RAIN
9. PENDULUM and ORBIT
10. Large picture (FULL)
11. What is saved
12. Problems and solutions

## 1. Quick start

1. Install **Todoroki Harmony** with ReaPack.
2. Add **JS: Harmony** to a track, then an instrument **after** it.
3. Choose the **Key** and the **Scale** at the top.
4. Click a pad of the DEGREES row, or press **1** to **7** (Harmony's window must have the focus). You hear the chord.
5. To play from a MIDI keyboard: arm the track, choose the keyboard as its input and turn monitoring on. Play a chord:
   Harmony recognises it and plays it again with its own voicing.
6. To write chords into the project, run the action **Todoroki_Harmony Bridge** once, then drag a chord onto a track.

Good first settings: turn on **SMOOTH** (the chords move gently into each other) and **BASS ROOT** (a solid bass).

## 2. The window

- **Top bar**: key, scale (21 scales), octave (**-** / **+**), **STOP** (stops the chord).
- **Tabs**: PLAY, PROGRESSIONS, MODULATION, SKETCH, HISTORY, RAIN, PENDULUM, ORBIT.
- **Size**: the texts and the buttons grow with the window. The default size is 1260 x 760.
- **Colours**: purple chords are outside the scale. A purple outline means selected or on.
- **Faders**: drag to change the value, **double click** to go back to the default.

## 3. PLAY page

**Chord**: name, function and notes of the last chord.

**Colours** (they apply to every chord you play; **x** clears them):

| Button | Effect |
|---|---|
| 7, 9, 11, 13 | add notes of the scale on top of the chord |
| sus2, sus4, no3 | replace or remove the third (one at a time) |

**Switches**

| Button | Effect |
|---|---|
| HOLD | on: the chord sounds until the next one. Off: it stops when you release the pad or the keys (same switch as LATCH in the panel) |
| SMOOTH | voice leading: each voice moves as little as possible from the last chord |
| BASS ROOT | adds the root of the chord in the bass, under the voicing |
| DRONE | plays the drone notes under every chord (choose them in the VOICING tab) |
| CHORDS OUT / CHORDS MUTED | muted: the chords are not sent, but they still drive Rain, Pendulum and Orbit |
| STOP | stops the chord |

**DEGREES**: one pad per degree of the scale. Click to play.

- **Long press** or **right click** opens the variants of the degree: chord type, colours, inversion. The chosen type stays on the pad.
- The small **1, 2, 3** mark the chords that usually follow the last one. `-> Fm` means that another type is suggested.
  Turn them off with NEXT-CHORD HINTS in the panel.

The three rows below follow the last chord:

| Row | What it offers |
|---|---|
| BORROWED | chords of another scale. **From chord**: the scale built on the last chord. **Scale type**: the same type of scale on that chord. **Parallel**: another mode on the same tonic (choose it next to the buttons) |
| PLR | the neo-Riemannian transformations of the chord, see below. **CHAIN**: each chord played becomes the new starting point. **BACK**: one step back |
| SUBSTITUTIONS | chords that can replace the last one: R relative, P parallel, V7 secondary dominant, subV7 tritone substitute, viio leading-tone diminished, M3 chromatic mediant, bVII7 backdoor dominant |

| PLR | Name | From C |
|---|---|---|
| P | parallel | Cm |
| L | leading-tone exchange | Em |
| R | relative | Am |
| N | nebenverwandt | Fm |
| S | slide | C#m |
| H | hexatonic pole | Abm (G#m) |
| PR | chromatic mediant | Eb |

**HISTORY** (bottom): the last 8 chords. Click to play one again.

## 4. Panel (right of the PLAY page)

Three tabs, side by side in this picture.

![The MIDI, VOICING and VOICES tabs](../../screenshots/harmony-panel.png)

The wheel scrolls a tab only when the window is too low, or when there are many voices.

### MIDI tab

- **MIDI OUT**: chords sent or muted, default channel, velocity.
- **WRITE INTO REAPER**: shows whether the Bridge is running, see chapter 7. CHORD LENGTH (in beats), INSERT LAST.
- **NEXT-CHORD HINTS**: the 1, 2, 3 on the degree pads.
- **MIDI KEYBOARD**
  - **Play chords**: the chord you play is recognised (C E G, Eb G C, D F A C...), then played with Harmony's voicing,
    channels, doublings and drone. Your own notes are not passed on, unless **THRU** is on.
  - **Reference**: your notes pass through. The chord you hold is the starting point of the voice leading for the next chord.
  - **LATCH**: the chord keeps sounding after you release the keys.
- **CONTROLLERS**: two CC faders. **CC** chooses the number, **L** (learn) takes the next controller you move.
  They are also parameters of the plugin, so you can automate them with envelopes.

### VOICING tab

- **VOICE LEADING**: ON (same as SMOOTH), number of voices (auto, or 2 to 8), **R** forgets the reference chord. The box
  shows the chord it starts from. Rules: no parallel fifths or octaves, no voice crossing, the 7th resolves down, the
  leading tone resolves up.
- **POSITION**: the order of the notes, from low to high. Write it, press Enter and turn on **CUSTOM**; **v** opens ready-made ones.
  - `1 3 5 7 9 11 13`: tones of the chord or of the scale. `R` = root.
  - `b9`, `#11`, `b13`, `7M`: with an accidental. `5+`: one octave higher.
  - Examples: `1 5 3 7` (open), `5 1 3 7` (drop 2), `3 5 7 9` (rootless).
  - **AUTO INVERSION**: also picks the closest rotation of the position.
- **DRONE**: fixed notes under every chord. Type them (`C2 G2`, `F#1`, `Bb-1` or MIDI numbers, C4 = middle C) and press
  Enter, or use **+**. **HOLD**: the drone is not played again at each chord. It can have its own channel.

### VOICES tab

- **ADD VOICES**: notes added to every chord: bass one octave lower, root below, or the root, third, fifth, seventh or top
  note one octave higher. **none** clears them.
- **VOICES & MIDI CHANNELS**: sends each voice to its own channel, so to its own instrument.
  - **BASS**: *Lowest note*, or *Root* (same as BASS ROOT).
  - **SPLIT**: *None* = all on the default channel. *All* = voice 1 on the first channel, voice 2 on the next, and so on.
    *Bass only* = the bass on the first channel, the other voices on the next one.
  - **One line per voice**: click the channel to choose another one (the split becomes custom). **+** adds a doubling
    (octave, chromatic or scale interval, *Custom...*). Click a doubling to remove it. **clear** removes them all.
  - *Custom...*: semitones (`7`, `-12`) or scale steps (`d2`), then Enter.

**Example, three instruments**: SPLIT = *Bass only*, FIRST CHANNEL = 1. Put a bass listening to channel 1 and a pad
listening to channel 2 on the track, then an instrument on channel 3 for the notes of Pendulum.

## 5. Keyboard shortcuts

Harmony's window must have the focus.

| Key | Action |
|---|---|
| 1 ... 7 | play the degree |
| 0 | stop |
| Left / Right | select a degree, without playing |
| Up / Down | change its chord type, without playing |
| Enter | play the selected chord |
| + / - | the **next** chord moves up / down: its upper voices rise or fall, the bass stays free. Press again to cancel. Works with or without SMOOTH |
| * or = | octave up |
| / or _ | octave down |
| Tab | next tab |
| Esc | close the variants, leave the large picture |

## 6. PROGRESSIONS, MODULATION, SKETCH, HISTORY

In these pages, click a chord to hear it. Drag a chord, or the name of a whole row, onto a track to write it (the Bridge must run).

![PROGRESSIONS page](../../screenshots/harmony-progressions.png)

- **PROGRESSIONS**: the most used and the most beautiful progressions of the current scale, in your key. **+ SKETCH** copies
  the row into the selected sketch, **INSERT** writes it at the edit cursor.
- **MODULATION**: ways to reach another key. Choose the new key, or a usual target (dominant, relative...). Each row starts on
  your tonic chord and lands on the new one: pivot chord, ii-V-I, dominant, backdoor, neo-Riemannian, chromatic mediant.
  **SWITCH TO THAT KEY** changes the key of Harmony.

![MODULATION page](../../screenshots/harmony-modulation.png)

- **SKETCH**: 7 slots (A to G) of up to 16 chords. Click a letter to select the slot. **+ LAST** adds the last chord played,
  **HISTORY** replaces the slot with the last 4 or 8 chords, **x** empties it. Right click a chord to move or remove it.
  Drag the `::` at the end of the row to write the whole sketch.

![SKETCH page](../../screenshots/harmony-sketch.png)

- **HISTORY**: the last 64 chords, newest first, played again exactly as they were (same notes and channels).

## 7. Writing chords into REAPER

A JSFX cannot write MIDI items, so an action does it: **Todoroki_Harmony Bridge** (ReaPack). Run it once per session; it
stays in the background. Run it again to stop it. To start it with REAPER, add it to your startup actions.

- **Drag and drop**: drag a chord, a progression, a sketch or a history entry out of Harmony's window and release it over a
  track. It goes into the MIDI item under the mouse, or into a new one (on the grid when snapping is on).
- **INSERT**: writes at the edit cursor, into the item open in the MIDI editor, or else into a new item on the selected
  track. The cursor moves to the end, so the next INSERT follows.
- **CHORD LENGTH** (MIDI tab): length of each chord, in beats.

What is written is what Harmony plays: voicing, channels, doublings, added voices and drone.

## 8. RAIN

Drops fall, bounce on the lines you draw and play a note at every impact. Rain starts stopped: press **RUN**. It plays on
**channel 2**: give that channel its own instrument.

![RAIN page](../../screenshots/harmony-rain.png)

**In the picture**

- Click an empty place: new line (when a line is selected, the first click only deselects it).
- Drag a line to move it, drag its ends to turn and stretch it. Right click deletes it.
- Wheel over a line: turn. Shift + wheel: stretch.
- Drag the emitter at the top to move it. Its small hollow square sets the width.

| Page | Settings |
|---|---|
| EMIT | generator, how the drops are born (see below), rate, density (chance of a drop on each step), intensity, humanize, drift, lanes (columns) |
| NOTES | where the notes come from, order, octave, range, note length, note on the ground, velocities |
| BOUNCE | bounce, velocity loss per bounce, split (one drop becomes several), split angle and depth, max bounces, walls |
| TIME | fall time in beats, free or on the grid, snap of the lines, run when stopped |
| MIDI | channel, trigger, *Keys make drops* (each key played makes a drop, between In low and In high) |
| LINE | selected line: angle, length, ignore impacts (% of the impacts that play nothing), duplicate, delete |
| SOURCES | up to 5 more emitters, each with its own place, rhythm, notes (or one fixed note) and channel |

- **Emission**: *Uniform* = anywhere in the width. *Gauss* = mostly near the centre. *Center* = one point. *LFO* = the point swings
  around the centre, in time with the project.
- **Notes from**: *Scale* = the key of Harmony. *Harmony* = the last chord played. *Progression* and *Sequence* = what you
  imported (see below).
- **Order**: *Position* = low on the left, high on the right. *Random*, *Up*, *Down*, *Up-Down* = like an arpeggio.
- A drop keeps its place in the pool: when the chord changes, its note follows.
- **PRESETS**: 8 presets and 10 slots of your own. A preset holds the sound settings and the lines, not the key, the notes
  source or the MIDI channel. Your slots are saved with the project.

**Importing into Rain**: select the track and run the action **Todoroki_Rain Import**. It opens a `.rain` file from the Chorder
Android app. Harmony is added to the track when it is missing.

A `.rain` file is plain text, one setting per line (`density 60`), plus `line x y length angle 0 0 0 ignore%`,
`chord root beats intervals name`, `seq notes...` and, for each extra source,
`src x y width rate density mode octave range pick note chan mute point intensity`
(mode 0 scale, 1 Harmony, 2 progression, 3 sequence, 4 one note).

## 9. PENDULUM and ORBIT

Orbs move in rhythm and play their note when they cross a line. Press **RUN**. Pendulum plays on **channel 3**, Orbit on
**channel 4**.

**Pendulum**: the orbs swing on strings of growing length.

![PENDULUM page](../../screenshots/harmony-pendulum.png)

**Orbit**: the orbs turn around a centre.

![ORBIT page](../../screenshots/harmony-orbit.png)

**In the picture**

- Click an orb or a line to edit it. Drag a line to turn it.
- Double click an empty place: new line. Right click: mute an orb, delete a line.
- When stopped, drag an orb to set where it starts.

| Page | Settings |
|---|---|
| ORBS | number (1 to 16), **Speed** (one cycle of the first orb, in beats), **Spread** (each next orb is this much faster; 100 % = 1:2:3... polyrhythm), **Offset** (each next orb starts later), Web (thin lines between the orbs). Pendulum: swing angle, which direction plays. Orbit: direction, shape |
| NOTES | notes from (as in Rain), low notes inside or outside, octave, note length, velocities |
| TIME | run when stopped, grid |
| MIDI | channel, trigger |
| ORB / LINE | orb: swing, speed, phase, note (steps up or down), mute. Line: angle, From / To (the part that plays), ignore impacts |

While REAPER plays, the orbs follow the project position: the same bar always gives the same notes.

Presets of Pendulum: Pendulum wave, Chimes, Metronomes, Cascade, One way. Presets of Orbit: Clockwork, Polyrhythm, Planets,
Spiral, Counter.

### Common to Rain, Pendulum and Orbit

- **TRIGGER** (MIDI page): a MIDI note starts it. *Gate* = while the note is held. *Toggle* = start / stop. *Restart* = from the
  beginning. **LEARN** takes the next note played. That note no longer plays chords.
- **RESTART**: start again from the beginning.
- **HQ / LITE**: LITE draws less light, for a slower computer.
- **LOG**: shows the last impacts. **FULL**: large picture.

## 10. Large picture (FULL)

**FULL** fills the plugin window with the picture. **EXIT** or **Esc** to leave. For a bigger picture, enlarge the FX
window first.

## 11. What is saved

Everything is saved with the project: settings, sketches, history, lines, orbs, your Rain presets. To find your settings
again in another project, save a REAPER preset of the plugin (**+** at the top of the FX window).

## 12. Problems and solutions

| Problem | Check |
|---|---|
| No sound | Is there an instrument after Harmony, on the same channel? Is CHORDS MUTED off? |
| The keys 1 to 7 do nothing | Click in Harmony's window first. REAPER may also ask for *Send all keyboard input to plug-in* in the FX menu |
| The MIDI keyboard does nothing | The track must be armed, with the keyboard as input and monitoring on |
| My own notes are not heard | *Play chords* replaces them: turn on THRU, or choose *Reference* |
| Drag and drop or INSERT does nothing | Run **Todoroki_Harmony Bridge**: the panel must say that it is running |
| Rain, Pendulum or Orbit is silent | Press RUN, and put an instrument on channel 2, 3 or 4. *Notes from: Harmony* needs a chord played first |
| Rain only plays when REAPER plays | Turn on *Run when stopped* (TIME page) |
| One MIDI key no longer plays chords | It is the TRIGGER note of Rain, Pendulum or Orbit: set the trigger to *Off* |
| A chord does not stop | HOLD (LATCH) is on: press STOP or **0** |
