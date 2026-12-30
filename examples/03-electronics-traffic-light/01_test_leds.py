# Light one LED at a time, to prove the wiring
# Wiring: GP13 (pin 17), GP14 (pin 19), GP15 (pin 20) -> 330 ohm resistor ->
#   long leg of the red, amber and green LEDs. Short legs -> GND (pin 18).
from machine import Pin
import time

time.sleep(0.1)    # let USB start first, or GP15 can stay off in Wokwi

red = Pin(13, Pin.OUT)
amber = Pin(14, Pin.OUT)
green = Pin(15, Pin.OUT)

for name, led in (("red", red), ("amber", amber), ("green", green)):
    print(name)
    led.value(1)
    time.sleep(1)
    led.value(0)
