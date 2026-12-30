# Build a traffic light

Wire three LEDs to a Raspberry Pi Pico and run the UK traffic light sequence.

**You need:**

- a Raspberry Pi Pico running MicroPython
- a breadboard
- a USB cable
- a red, an amber and a green 5 mm LED
- 3× 330 Ω resistors
- jumper wires

**Tested on hardware:** not yet.

First time with a Pico? Make the setup lesson and run it once:

```bash
./do-nothing/do-nothing new pico-setup lessons/00-pico-setup "Set up a Pico"
./lessons/00-pico-setup/teach.sh
```

## Lesson

```bash
./examples/03-electronics-traffic-light/teach.sh --help      # what's covered, modes, keys
./examples/03-electronics-traffic-light/teach.sh --dry-run   # read it all, run nothing
./examples/03-electronics-traffic-light/teach.sh             # step by step
```

## Wiring

**Unplug USB before wiring.** Check pins on [pico.pinout.xyz](https://pico.pinout.xyz).

```text
GP13 (pin 17) ──► 330 Ω ──► red LED long leg
GP14 (pin 19) ──► 330 Ω ──► amber LED long leg
GP15 (pin 20) ──► 330 Ω ──► green LED long leg
all three short legs ──► GND (pin 18)
```

![Wiring diagram: the Pico, three LEDs with resistors and the ground rail](wiring.svg)

**See it before you build it:** [`diagram.json`](diagram.json) is the same circuit for [Wokwi](https://wokwi.com), a simulator in your browser. Start a [new Pico project](https://wokwi.com/projects/new/micropython-pi-pico), then replace its `diagram.json` with this one and its `main.py` with [`01_test_leds.py`](01_test_leds.py).

## Scripts

| Script | What it does | New idea |
|---|---|---|
| [`01_test_leds.py`](01_test_leds.py) | Light each LED in turn | testing the circuit first |
| [`02_traffic_light.py`](02_traffic_light.py) | Run the full sequence | driving outputs from a list |

## If it doesn't work

1. **One LED stays dark:** it's in backwards, or its resistor is in the wrong row.
2. **They all stay dark:** the − rail isn't joined to GND (pin 18).
3. **The wrong one lights:** two GPIO wires are swapped.
