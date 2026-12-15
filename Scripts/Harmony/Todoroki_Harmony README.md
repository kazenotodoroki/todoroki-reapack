# Harmony

ChordMachineGun 2 as a JSFX (`FX/Todoroki Harmony.jsfx`): it sits on the track, sends MIDI, and keeps
the voicing engine, the MIDI channels and the doublings of ChordMachineGun 2 unchanged.
No synth inside: put an instrument (or several, one per channel) after it.

There are no Ctrl / Alt / Shift / Space combinations any more: every function is a button or a tab.

## Install

One file, nothing else: copy `Todoroki Harmony.jsfx` into REAPER's `Effects` folder
(*Options → Show REAPER resource path*), then in the FX browser press **F5**. Or ReaPack → *Todoroki Harmony*. Add **JS: Harmony** to a track, arm the track for MIDI input
(and turn on monitoring) to play it from a keyboard.

## The PLAY page (like the Play screen of Chorder)

- **Header**: key, scale, octave (− / +, keypad * and /), **STOP**. **PLAY | RAIN** tabs.
- **Chord**: name, function and notes of the last chord.
- **Colors**: 7 9 11 13 sus2 sus4 no3, on every chord (sus2 / sus4 / no3 are exclusive). `x` clears.
- **HOLD** (on: the chord sounds until the next one, as in ChordMachineGun 2; off: it stops when you
  release the pad or the keys), **SMOOTH** (voice leading: each chord moves as little as possible from the last one), **BASS ROOT**, **DRONE**, **STOP**.
- **Degrees**: one pad per degree. Click = play. **Long press or right click = variants**: every chord type
  of the degree, the colors and the inversion. Purple pads are outside the key.
- **Borrowed** (from the chord / scale type / parallel), **PLR** (CHAIN: each PLR chord played becomes the
  new origin; BACK), **Substitutions**: rows of pads that follow the last chord.

## Keys (window focused)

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

## Panel (right, scrolls with the wheel)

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

## Rain inside Harmony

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

## Tabs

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

## Writing chords into REAPER: the Harmony Bridge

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

## Real full screen (no REAPER bars)
FULL fills the FX window. To cover the **whole screen** (no REAPER title bar, no FX window header), run the
action **Todoroki_Fullscreen** once per session (or add it to your startup actions; it needs the
js_ReaScriptAPI extension). Then FULL turns the floating FX window into a borderless window over its
monitor, and EXIT (or Esc in Harmony) puts it back.
