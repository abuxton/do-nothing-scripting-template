# A UK traffic light (Ctrl+C to stop)
# Wiring: GP13 (pin 17), GP14 (pin 19), GP15 (pin 20) -> 330 ohm resistor ->
#   long leg of the red, amber and green LEDs. Short legs -> GND (pin 18).
from machine import Pin
import time

time.sleep(0.1)    # let USB start first, or GP15 can stay off in Wokwi

red = Pin(13, Pin.OUT)
amber = Pin(14, Pin.OUT)
green = Pin(15, Pin.OUT)

# Each step: red, amber, green (1 = on), then how many seconds it lasts
SEQUENCE = [
    (1, 0, 0, 4),
    (1, 1, 0, 1),
    (0, 0, 1, 4),
    (0, 1, 0, 1),
]

while True:
    for r, a, g, seconds in SEQUENCE:
        red.value(r)
        amber.value(a)
        green.value(g)
        time.sleep(seconds)
