#!/usr/bin/env bash
# {{TITLE}}
#   ./{{FOLDER}}/teach.sh --help      what's covered, modes, keys
#   ./{{FOLDER}}/teach.sh --dry-run   read the whole lesson, run nothing
#   ./{{FOLDER}}/teach.sh             do it, step by step
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON" || exit 1
until [ -f do-nothing/do-nothing.sh ] || [ "$PWD" = / ]; do cd ..; done
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="{{TITLE}}"
DN_DESC="Do this once per project. The other electronics lessons need it. You will:
- install mpremote
- put MicroPython on the Pico
- blink the Pico's own LED"
MPR=".venv/bin/python -m mpremote"   # keeps working if .venv/bin/mpremote breaks

dn_steps() {
  # ── Part 1: your computer ──────────────────────────────────────────
  explain "What a Pico is" \
"The Raspberry Pi Pico is a microcontroller: a tiny computer that runs ONE program, with no operating system. It has 26 pins, called GPIO pins, that you can wire things to. This lesson needs only the Pico and a USB cable that carries data."

  cmd "Check you have Python 3" \
"We'll use a small Python tool, mpremote, to talk to the Pico from the terminal." \
"python3 --version"

  cmd "Create a virtual environment" \
"A venv is a private Python install inside this project (.venv/), so the tools we add don't affect the rest of your system. --clear empties any existing .venv first." \
"python3 -m venv --clear .venv"

  cmd "Install mpremote" \
"mpremote is MicroPython's official command-line tool. It can:
- run a file on the Pico
- copy files to it
- give you a live Python prompt" \
".venv/bin/python -m pip install --upgrade mpremote && $MPR version"

  # ── Part 2: firmware ───────────────────────────────────────────────
  explain "What is firmware, and what is BOOTSEL?" \
"A new Pico doesn't understand Python yet, so we copy MicroPython onto it once:
1. Hold the BOOTSEL button while plugging it in.
2. The Pico appears as a USB drive.
3. Copy a .uf2 file onto that drive.
4. The Pico installs it and restarts.
You can't break it this way: BOOTSEL mode is built into the chip."

  guide "https://micropython.org/download/" "Download MicroPython" \
"Search the page for your exact board:
- Pico
- Pico W
- Pico 2
- Pico 2 W
Download the newest .uf2 file under Releases. The wrong board's file won't work."

  manual "Enter BOOTSEL mode" \
"1. Unplug the Pico.
2. Hold down the white BOOTSEL button.
3. Plug in the USB cable, then let go.
A drive called RPI-RP2 appears (RP2350 on a Pico 2)."

  manual "Install it" \
"Drag the .uf2 file onto that drive. The drive vanishes as the Pico restarts into MicroPython. Your computer may complain that the disk wasn't ejected; that's expected."

  cmd "Is the Pico there?" \
"mpremote lists the USB serial devices it can see. One line should mention MicroPython." \
"sleep 2; $MPR connect list"

  # ── Part 3: run some code ──────────────────────────────────────────
  cmd "Blink the Pico's own LED" \
"'mpremote run' sends a file to the Pico's memory and runs it there, without saving it on the Pico. The small LED beside the USB port should blink five times." \
"$(show_and_run "$MPR run" 01_blink.py)"

  explain "Recap" \
"Your computer can now run Python on the Pico. .venv/ belongs to this project folder: if you move the folder and mpremote stops working, run this lesson's venv and mpremote steps again."
}

dn_main "$@"
