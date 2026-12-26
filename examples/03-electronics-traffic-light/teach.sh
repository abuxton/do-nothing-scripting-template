#!/usr/bin/env bash
# Build a traffic light
#   ./examples/03-electronics-traffic-light/teach.sh --help      what's covered, modes, keys
#   ./examples/03-electronics-traffic-light/teach.sh --dry-run   read the whole lesson, run nothing
#   ./examples/03-electronics-traffic-light/teach.sh             do it, step by step
LESSON="$(cd "$(dirname "$0")" && pwd)"
cd "$LESSON" || exit 1
until [ -f do-nothing/do-nothing.sh ] || [ "$PWD" = / ]; do cd ..; done
. do-nothing/do-nothing.sh || exit 1

DN_TITLE="Build a traffic light"
DN_DESC="Wire three LEDs to a Raspberry Pi Pico and run the traffic light sequence on them. Covers:
- LEDs
- resistors
- output pins
- testing a circuit before trusting it"
MPR=".venv/bin/python -m mpremote"   # from the pico-setup kit

dn_steps() {
  # ── Part 1: the theory ─────────────────────────────────────────────
  explain "What you need" \
"Get these ready:
- a Raspberry Pi Pico running MicroPython
- a breadboard
- a USB cable
- a red 5 mm LED
- an amber 5 mm LED
- a green 5 mm LED
- three 330 ohm resistors
- jumper wires"

  explain "Is your Pico set up?" \
"You need MicroPython on the Pico and mpremote on your computer, once per project. If you haven't done that yet, make the setup lesson and run it first:
./do-nothing/do-nothing new pico-setup lessons/00-pico-setup \"Set up a Pico\"
./lessons/00-pico-setup/teach.sh"

  explain "Why each LED needs a resistor" \
"An LED takes as much current as it can get, which can damage it and the Pico's pin. A resistor in line with it sets a limit. With 330 ohms on the Pico's 3.3 V, each LED gets only a few thousandths of an amp: plenty to see, and safe for the pin."

  explain "Which way round?" \
"An LED only works one way. The long leg faces the GPIO pin and the short leg goes to GND. A resistor works either way round."

  guide "https://wokwi.com/projects/new/micropython-pi-pico" "Try the circuit in Wokwi" \
"Wokwi is a simulator in your browser: you can see the circuit and run it before you build it. The files to copy are in $LESSON. In the page that opens:
1. Replace everything in its diagram.json tab with our diagram.json.
2. Replace everything in its main.py tab with our 01_test_leds.py.
3. Press the green play button.
Each LED should light in turn: red, amber, green.
The picture leaves out the breadboard. The next steps cover that."

  # ── Part 2: build the circuit ──────────────────────────────────────
  manual "Unplug the Pico" \
"Disconnect USB before changing anything."

  manual "Wire the three LEDs" \
"GP13 (pin 17) -> 330 ohm resistor -> RED long leg
GP14 (pin 19) -> 330 ohm resistor -> AMBER long leg
GP15 (pin 20) -> 330 ohm resistor -> GREEN long leg
All three short legs -> the breadboard's - rail
The - rail -> GND (pin 18)
Pin 18 sits between GP13 and GP14, so don't count it as a GPIO pin."

  manual "Check before you power up" \
"Trace each path with a finger, in this order:
1. GPIO pin
2. resistor
3. long leg
4. short leg
5. the - rail
6. GND
Is there a resistor in all three? Happy? Plug the USB cable back in."

  cmd "Is the Pico there?" \
"mpremote lists the USB serial devices it can see. Nothing listed? Try another cable: some only carry power." \
"$MPR connect list"

  # ── Part 3: code ───────────────────────────────────────────────────
  cmd "Test the wiring first" \
"This lights one LED at a time and prints its name. If the name and the colour don't match, two wires are swapped. Finding that now means a wiring fault can't look like a code fault later." \
"$(show_and_run "$MPR run" 01_test_leds.py)"

  cmd "Run the traffic light (Ctrl+C to stop)" \
"Each step of the sequence says which LEDs are on and for how long. It's the same order as the development example:
1. red
2. red and amber
3. green
4. amber" \
"$(show_and_run "$MPR run" 02_traffic_light.py)"

  # ── Part 4: wrap up ────────────────────────────────────────────────
  cmd "Turn everything off" \
"Outputs keep their last state when a program stops, so set all three LEDs LOW." \
"$MPR exec \"from machine import Pin; [Pin(p, Pin.OUT).value(0) for p in (13, 14, 15)]; print('All off')\""

  explain "If an LED doesn't light" \
"Check these in order:
1. It's in backwards: turn it round.
2. Its resistor isn't in the same row as its leg or its wire.
3. None of them light: the - rail isn't joined to GND (pin 18).
4. The wrong one lights: two GPIO wires are swapped."

  explain "Recap" \
"What you did:
- limited current with resistors
- tested the circuit before the program
- drove three outputs from one list
Try next: add a button that asks for the green light."
}

dn_main "$@"
