# {{TITLE}}

TODO: one sentence on what the learner will build.

**You need:**

- a Raspberry Pi Pico running MicroPython
- a breadboard
- a USB cable
- TODO: the other parts, one per line, with values

**Tested on hardware:** not yet. TODO: change this once you've built it.

## Lesson

```bash
./{{FOLDER}}/teach.sh --help      # what's covered, modes, keys
./{{FOLDER}}/teach.sh --dry-run   # read it all, run nothing
./{{FOLDER}}/teach.sh             # step by step
```

## Wiring

**Unplug USB before wiring.** Check pins on [pico.pinout.xyz](https://pico.pinout.xyz).

```text
TODO: the circuit, one connection per line
GP15 (pin 20) ──► 330 Ω ──► LED long leg
LED short leg ──► GND (pin 18)
```

TODO: draw `wiring.svg` from [`wiring.yaml`](wiring.yaml), then show it here with an image link.

**See it before you build it:** [`diagram.json`](diagram.json) is the same circuit for [Wokwi](https://wokwi.com), a simulator in your browser. Start a [new Pico project](https://wokwi.com/projects/new/micropython-pi-pico), then replace its `diagram.json` with this one and its `main.py` with [`01_test.py`](01_test.py).

## Scripts

| Script | What it does | New idea |
|---|---|---|
| [`01_test.py`](01_test.py) | Blink three times to prove the wiring | TODO: the one new idea |

## If it doesn't work

1. **TODO: what you see:** the likely cause, and the fix.
