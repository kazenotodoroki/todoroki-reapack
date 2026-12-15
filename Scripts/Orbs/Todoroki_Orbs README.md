# Pendulum and Orbit

Two JSFX (`FX/Todoroki Pendulum.jsfx`, `FX/Todoroki Orbit.jsfx`), also as tabs of Harmony. MIDI out only:
put an instrument after them (in Harmony: Pendulum on channel 3, Orbit on channel 4 by default).

- **Pendulum**: the orbs hang from one pivot on strings of growing length and swing. Lines across the half
  circle play the note of each orb that crosses them.
- **Orbit**: the orbs turn around one centre. Rays from the centre play the note of each orb that crosses them.

Each orb is one note of the pool (inside = first note, or outside with *Low outside*).

## Interface

**RUN / STOP**, **PRESETS** (Pendulum: Pendulum wave, Chimes, Metronomes, Cascade, One way. Orbit: Clockwork,
Polyrhythm, Planets, Spiral, Counter).

In the picture: click an orb or a line to edit it, drag a line to turn it, double click an empty place for
a new line, right click an orb to mute it, right click a line to delete it.

| Page | Settings |
|---|---|
| **ORBS** | number of orbs (1-16), Orbit **Shape** (circle, triangle, diamond, hexagon), **Web** (thin lines between the orbs), **Speed** (one cycle of the first orb, 32 to 1/2 beat, follows the tempo), **Spread** (each next orb this much faster; 100 % = 1:2:3:4 polyrhythm), **Offset** (each next orb this much later in its cycle), Pendulum: **Swing** (angle) and **Trigger** (both ways, left to right, right to left); Orbit: **Direction** (clockwise, alternate, counter) |
| **NOTES** | **Notes from**: Scale, Play (the chord held on the MIDI input; in Harmony: Harmony's last chord), Progression and Sequence (imported into Rain, in Harmony); low notes inside / outside, key and scale (alone), octave, note length, velocity range, velocity by speed (fast orbs / bottom of the swing are louder), random or fixed |
| **TIME** | run when stopped, grid (the notes wait for the next step) |
| **MIDI** | channel; alone: MIDI thru |
| **ORB / LINE** | orb: swing x, speed x, phase, note (steps up / down), mute. Line: angle, from / to (only the orbs in that part of the line play) |

**Start positions.** When stopped, the orbs glide back to where they start. Drag an orb while stopped to set
its start position (saved as its phase).

**Spread** moves in steps of 0.1 % and its fader is finer near 0.

**FULL / LOG / RESTART** (corner of the picture): full screen filling a 16:9 window (console on the left,
readouts on the right, EXIT or Esc to leave), the white impact console (`> beat  orb  line  note  velocity`),
start again from the beginning.

**HQ / LITE**: LITE draws fewer layers of light and no trails. The orbs are drawn at the exact time of each
frame (smooth). Line page: **Ignore impacts** = the % of the crossings of that line that play nothing.
A click in the void deselects.

**MIDI trigger** (MIDI page): Gate / Toggle / Restart from a note (or any note), on a channel (or omni), with
LEARN. The trigger note is used up. In Harmony, the triggers of Rain, Pendulum and Orbit are checked before
the chords.

While REAPER plays, the orbs follow the project position: the same bar always gives the same notes.

## Real full screen (no REAPER bars)
FULL fills the FX window. To cover the **whole screen** (no REAPER title bar, no FX window header), run the
action **Todoroki_Fullscreen** once per session (or add it to your startup actions; it needs the
js_ReaScriptAPI extension). Then FULL turns the floating FX window into a borderless window over its
monitor, and EXIT (or Esc in Harmony) puts it back.
