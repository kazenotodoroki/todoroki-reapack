# @description Reaper To Kontakt
# @author Todoroki
# @version 1.1
# @changelog
#   - Round robins without a velocity in the name (Mic_C4_RR1.wav) are sorted into their group folders
#   - Regions Creator 1.1 now uses the same octaves (C3 = 60): no more 2-octave shift
# @provides
#   [nomain] .
# @about
#   Step 5 of the sampling workflow (see Regions Creator): renames and sorts the samples rendered in REAPER, ready to be
#   dropped into Kontakt. It does not create a Kontakt instrument. External tool: run it with Python, outside REAPER.
#
#   Choose the folder of the WAV files. Names: `Mic_C4_064_RR1.wav` (microphone, note, velocity, round robin).
#   Velocity and round robin are optional.
#
#   - The note becomes its MIDI number, with C3 = 60: `Mic_C4_064_RR1.wav` becomes `Mic_072_064_RR1.wav`.
#   - One folder per microphone when there are several.
#   - One folder per round robin inside it: `group_01`, `group_02`...
#
#   The files are **moved and renamed** in place: work on a copy of your renders.
#
#   **Samples recorded with Regions Creator 1.0:** C4 was MIDI note 48 there, and this tool numbers C4 as 72. After
#   importing them into Kontakt, move them 2 octaves down.

import os
import re
import shutil
from collections import defaultdict
from tkinter import filedialog
from tkinter import Tk

NOTE_TO_NUMBER = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}

def note_to_midi(note):
    """C4, C#4, Bb2 or C-1 -> MIDI note number (C3 = 60), None when it is not a note."""
    m = re.fullmatch(r"([A-Ga-g])([#b]?)(-?\d+)", note or "")
    if not m:
        return None
    number = NOTE_TO_NUMBER[m[1].upper()] + (int(m[3]) + 2) * 12
    number += {"#": 1, "b": -1, "": 0}[m[2]]
    return number if 0 <= number <= 127 else None

def parse_filename(filename):
    """Mic_C4_064_RR1.wav -> microphone, MIDI note (3 digits), velocity, round robin."""
    parts = os.path.splitext(filename)[0].split('_')
    instrument = parts[0]
    number = note_to_midi(parts[1]) if len(parts) > 1 else None
    note = f"{number:03}" if number is not None else None
    velocity = round_robin = None
    for part in parts[2:]:
        if re.fullmatch(r"RR\d+", part):
            round_robin = part
        elif part.isdigit():
            velocity = part
    return instrument, note, velocity, round_robin

def move_files(source_folder):
    """Organize and move files based on their instrument and round robin group."""
    files_by_instrument = defaultdict(list)

    # Group files by instrument
    for filename in os.listdir(source_folder):
        if filename.endswith(".wav"):
            instrument, note, velocity, round_robin = parse_filename(filename)
            files_by_instrument[instrument].append((filename, round_robin, note))

    # Create folders and move files
    for instrument, files in files_by_instrument.items():
        if len(files_by_instrument) > 1:
            instrument_folder = os.path.join(source_folder, instrument)
            if not os.path.exists(instrument_folder):
                os.makedirs(instrument_folder)
        else:
            instrument_folder = source_folder

        rr_groups = defaultdict(list)
        for filename, round_robin, note in files:
            rr_groups[round_robin].append((filename, note))

        for rr, files in rr_groups.items():
            if rr:
                rr_number = rr.replace('RR', '').replace('.wav', '')
                rr_folder_name = f'group_{int(rr_number):02d}'
                rr_folder = os.path.join(instrument_folder, rr_folder_name)
                if not os.path.exists(rr_folder):
                    os.makedirs(rr_folder)
            else:
                rr_folder = instrument_folder

            for filename, note in files:
                if note:
                    stem, extension = os.path.splitext(filename)
                    parts = stem.split('_')
                    parts[1] = note
                    new_filename = '_'.join(parts) + extension
                else:
                    new_filename = filename
                shutil.move(os.path.join(source_folder, filename), os.path.join(rr_folder, new_filename))

if __name__ == "__main__":
    root = Tk()
    root.withdraw()  # We don't need a full Tk window, so remove the main window
    source_folder = filedialog.askdirectory(title="Select the folder to process")  # Display the folder selection dialog
    if source_folder:  # If a folder was selected
        move_files(source_folder)
    input("Press Enter to exit...")
