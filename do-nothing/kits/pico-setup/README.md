# {{TITLE}}

Install `mpremote`, put MicroPython on the Pico and blink its own LED. Do this once per project.

**You need:**

- any Raspberry Pi Pico
- a USB cable that carries data
- Python 3

**Tested on hardware:** not yet as this lesson. The steps are adapted from [pihut-advent Day 1](https://github.com/abuxton/pihut-advent/tree/main/let-it-glow/day01).

## Lesson

```bash
./{{FOLDER}}/teach.sh --help      # what's covered, modes, keys
./{{FOLDER}}/teach.sh --dry-run   # read it all, run nothing
./{{FOLDER}}/teach.sh             # step by step
```

## Scripts

| Script | What it does | New idea |
|---|---|---|
| [`01_blink.py`](01_blink.py) | Blink the onboard LED five times | output pins |

## If it doesn't work

1. **No drive appears:** the cable may only carry power. Try another, and hold BOOTSEL until it's plugged in.
2. **`mpremote` finds no device:** close anything else using the Pico, such as Thonny, then unplug it and plug it back in.
3. **`Permission denied` on Linux:** add yourself to the `dialout` group with `sudo usermod -aG dialout "$USER"`, then log out and in.
