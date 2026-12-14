# Rain

Generative MIDI effect for REAPER. Drops fall from an emitter at the top, bounce on lines you draw at any angle, and play their note at every impact. Rain only sends MIDI: put a synth after it on the same track, or record the track's MIDI output.

Two files:
- **Rain** (`FX/Todoroki Rain.jsfx`): the effect, with its own window.
- **Todoroki_Rain Import** (action): opens a `.rain` made in the Chorder Android app, or a ChordMachineGun progression, in the Rain of the selected track.

## Start
1. Add **JS: Rain** to a track, then a synth after it.
2. Press play (or leave **Run when stopped** on: the rain also falls when REAPER is stopped, at the project tempo).
3. Drag the emitter at the top to move it (its small hollow square sets the width). Click the empty space to add a line. Drag a line to move it, drag its ends to turn and stretch it. Mouse wheel over a line turns it, Shift + wheel stretches it, right-click deletes it.

## Pages
| Page | What it sets |
|---|---|
| **Emit** | Generator on/off, note at birth, emission (Uniform, Gauss, Center, LFO), centre, width / spread / depth, LFO period and shape, rate (1/1 … 1/16T), density (chance of a drop on each step), intensity, humanize, drift, lanes |
| **Notes** | Pool (Scale, Chord, Sequence), pick (Position, Random, Up, Down, Up-Down), key, scale (the 21 ChordMachineGun scales), octave, range, note length, note on the ground, velocity range, follow the progression, live chords |
| **Bounce** | Bounce (elasticity), velocity loss per bounce, split (1 = no split, up to 6 drops), split angle, split depth (how many impacts split), max bounces, walls |
| **Time** | Fall time in beats, grid, free or on the grid timing, snap, run when stopped |
| **MIDI** | MIDI in, thru, In low / In high, MIDI channel |
| **Line** | The selected line: angle, length, duplicate, delete |

## Emission
- **Uniform**: anywhere between centre − width and centre + width.
- **Gauss**: most drops near the centre, fewer towards the sides (spread).
- **Center**: every drop from the same point.
- **LFO**: the emission point swings around the centre (depth) over the LFO period, in beats, synced to the project. Shapes: sine, triangle, saw, sample & hold.

**Lanes** snap the birth points to N columns.

## Notes
The notes come from the drops, not from the lines: a drop gets its note when it is born and plays it at every impact (lines and ground). Its splits keep it too. The colour of a drop is its note; a line lights up in the colour of the note that hits it.
- **Pool**: **Scale** = the degrees of the key from the octave; **Chord** = the tones of the current chord of the progression (or of the tonic chord), and a falling drop follows the chord changes; **Sequence** = the notes of the sequence (set by a `.rain` file).
- **Pick**: **Position** = where the drop is born (low on the left, high on the right: with LFO emission the rain becomes a melody); **Random**; **Up / Down / Up-Down** = the next note of the pool for each new drop, like an arpeggio.
- **Range**: how many notes of the pool are used.
- **Note on ground** and **Note at birth** play the drop's note too.
- **Live chords**: the notes held on the track's MIDI input become the chord of the rain (the lowest is the root); the chord stays when you release. Held notes win over the progression. Turn **MIDI in** off if the played notes should only steer the harmony and not create drops.

## Staying in time
- **Fall** is measured in beats: a drop always takes the same number of beats to fall the whole height, whatever the tempo.
- The generator creates drops on its **rate** grid, synced to the project.
- **On the grid** delays every impact to the next step of the **grid** division, so the rain stays in time whatever the speed of the drops. **Free** plays the impacts exactly when they happen.
- Loops and seeks stop the waiting notes, nothing hangs.

## MIDI in
With **MIDI in** on, each note received creates a drop that keeps this note. With Uniform emission its pitch places it between **In low** and **In high** inside the emission width; with the other emissions it falls from the emitter. Its velocity becomes the drop's intensity. **Thru** lets the played notes pass; other MIDI messages always pass.

## Import
Run **Todoroki_Rain Import** with the track selected (Rain is added to it when missing):
- **Open a .rain file**: a Rain exported from Chorder (*Rain → Export*): lines, every setting, progression, sequence, name. Offers to set the project tempo to the Rain's tempo.
- **ChordMachineGun 2 sketch A…G**: the chords of a sketch slot become Rain's progression (with the key of ChordMachineGun 2); switches the notes to Chord mode when they were on Scale. **Beats per chord** sets the length of each chord.
- **Key of ChordMachineGun 2 / 1**: only the key and scale.

Everything (lines, progression, settings) is saved in the project. All settings are also automatable REAPER parameters.

## .rain file
Plain text, one setting per line (`density 60`), plus `line x y length angle 0 0 0`, `chord root beats intervals name` and `seq notes…`. The same keys as the parameters of the effect.
