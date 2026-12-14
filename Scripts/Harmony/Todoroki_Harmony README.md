# Harmony

ChordMachineGun 2 as a JSFX (`FX/Todoroki Harmony.jsfx`): it sits on the track, sends MIDI, and keeps
the voicing engine, the MIDI channels and the doublings of ChordMachineGun 2 unchanged.
No synth inside: put an instrument (or several, one per channel) after it.

There are no Ctrl / Alt / Shift / Space combinations any more: every function is a button or a tab.

## Install

ReaPack → *Todoroki Harmony*. Add **JS: Harmony** to a track, arm the track for MIDI input
(and turn on monitoring) to play it from a keyboard.

## The PLAY page

- **Header**: key, scale, octave (− / +), **STOP** (all notes off). **PLAY | RAIN** tabs.
- **Chord**: name, notes and function of the last chord; **INVERSION** − / + for the selected degree.
- **COLORS**: 7 9 11 13 sus2 sus4 no3, added to every chord (sus2 / sus4 / no3 are exclusive). `x` clears.
- **Rows**: GRID (the degrees), BORROW, PLR, SUBST.
  - *Borrow*: the chords of another scale over the selected degree — the scale of the chord,
    another scale type on the same tonic, or the parallel scale (choose it in the panel).
  - *PLR*: P L R N S H PR from the current triad. **GO DOWN** makes the highlighted chord the new
    origin, **BACK** returns, the path is clickable.
  - *Substitutions*: relative, parallel, V7/, subV7/, vii°/, chromatic mediant, bVII7/.
  - Cells in the accent colour are outside the key.
- **Grid**: one column per degree, every chord type of the degree; the dim cells are outside the scale.
  A click selects the type of the degree and plays it.

## Keys (window focused)

| Key | Action |
|---|---|
| 1 … 7 (top row or numeric keypad) | GRID tab: play the degree with its selected type. Other tabs: play the cell 1…7 of the row |
| 0 | stop |
| + / − | octave |
| ← → | select the degree (no sound) |
| ↑ ↓ | chord type of the degree (no sound) |
| Enter | play the selected chord |
| Tab | PLAY / RAIN |

## Panel (right, scrolls with the wheel)

- **MIDI OUT**: default channel, velocity (also a slider, automatable).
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
- **VOICES & MIDI CHANNELS** — the "split":
  - BASS: lowest note or root in the bass (bass root adds the root under the voicing).
  - SPLIT: none (every voice on MIDI OUT), all (voice 1 → first channel, voice 2 → next…), bass only
    (bass → first channel, upper voices → the next one).
  - One line per voice: click its channel to choose one (the split becomes *custom*), `+` adds doublings
    (octave above / below, intervals, scale steps), click a doubling to remove it.

## Rain inside Harmony

The RAIN tab is the Rain JSFX (same engine and settings). Its **MIDI** page has its own channel, so
the drops can go to another instrument than the chords. With **Live chords** on, Rain plays the notes of
the last chord of Harmony: grid, rows or chords played on the keyboard.

The **Rain Import** action works on Harmony too (the first Rain or Harmony of the selected track).

## What is still in ChordMachineGun 2

Progressions, modulation, sketch slots, history, next-chord hints and writing chords into MIDI items
(drag and drop to tracks) come next, with a companion action for the item side.
