# {{TITLE}} – test the wiring
# Wiring: TODO: the same connections as teach.sh, so this file makes sense alone
from machine import Pin
import time

time.sleep(0.1)    # let USB start first, or GP15 can stay off in Wokwi

led = Pin(15, Pin.OUT)    # GP15 is physical pin 20

for _ in range(3):
    led.value(1)
    time.sleep(0.5)
    led.value(0)
    time.sleep(0.5)

print("Did it blink three times?")
