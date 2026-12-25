# Blink the Pico's own LED five times. Nothing to wire.
from machine import Pin
import time

led = Pin("LED", Pin.OUT)    # "LED" finds the right pin on every Pico model

for _ in range(5):
    led.value(1)
    time.sleep(0.3)
    led.value(0)
    time.sleep(0.3)

print("Hello from the Pico")
