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
DN_DESC="TODO: one or two sentences on what this lesson covers."
MPR=".venv/bin/python -m mpremote"   # from the pico-setup kit

dn_steps() {
  # ── Part 1: the theory ─────────────────────────────────────────────
  explain "What you need" \
"Get these ready:
- a Raspberry Pi Pico running MicroPython
- a breadboard
- a USB cable
- TODO: the other parts, one per line, with values"

  explain "How it works" \
"TODO: the one electrical idea behind this circuit, in plain words."

  guide "https://wokwi.com/projects/new/micropython-pi-pico" "Try the circuit in Wokwi" \
"Wokwi is a simulator in your browser: you can see the circuit and run it before you build it. The files to copy are in $LESSON. In the page that opens:
1. Replace everything in its diagram.json tab with our diagram.json.
2. Replace everything in its main.py tab with our 01_test.py.
3. Press the green play button.
TODO: what you should see.
The picture leaves out the breadboard. The next steps cover that."

  # ── Part 2: build the circuit ──────────────────────────────────────
  manual "Unplug the Pico" \
"Disconnect USB before changing anything."

  manual "Wire it up" \
"TODO: one connection per line, with the GPIO name and the physical pin number, such as:
GP15 (pin 20) -> 330 ohm resistor -> LED long leg
LED short leg -> GND (pin 18)"

  manual "Check before you power up" \
"Check these:
- Trace each connection with a finger.
- 3.3 V must never touch GND directly.
- TODO: the mistake to look for.
Happy? Plug the USB cable back in."

  cmd "Is the Pico there?" \
"mpremote lists the USB serial devices it can see. Nothing listed? Try another cable: some only carry power." \
"$MPR connect list"

  # ── Part 3: code ───────────────────────────────────────────────────
  cmd "Test the wiring first" \
"A tiny program that tests only the circuit, so a wiring fault can't look like a code fault. TODO: what you should see." \
"$(show_and_run "$MPR run" 01_test.py)"

  # ── Part 4: wrap up ────────────────────────────────────────────────
  cmd "Turn everything off" \
"Outputs keep their last state when a program stops. TODO: list every output pin you used." \
"$MPR exec \"from machine import Pin; [Pin(p, Pin.OUT).value(0) for p in (15,)]; print('All off')\""

  explain "If it doesn't work" \
"Try these in order:
1. TODO: what you see: the likely cause and the fix.
2. TODO: and the next one."

  explain "Recap" \
"TODO: what the learner now knows, and whether to leave the circuit in place."
}

dn_main "$@"
