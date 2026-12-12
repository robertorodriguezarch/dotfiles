#!/usr/bin/env python3

import time
from evdev import InputDevice, UInput, ecodes as e

DEVICE = (
    "/dev/input/by-id/"
    "usb-Logitech_G502_HERO_Gaming_Mouse_0667396F3131-if01-event-kbd"
)

DEBOUNCE = 0.200

last_release = float("-inf")
ctrl_down = False
ctrl_w_active = False

device = InputDevice(DEVICE)
output = None

try:
    with device.grab_context():
        output = UInput.from_device(
            device,
            name="G502 Debounced Keyboard",
            vendor=0x1209,
            product=0x5020,
        )

        print("G502 debounce filter running.", flush=True)

        for event in device.read_loop():

            if event.type == e.EV_KEY:

                if event.code == e.KEY_LEFTCTRL:
                    ctrl_down = event.value != 0

                elif event.code == e.KEY_W:

                    if event.value == 1 and ctrl_down:
                        ctrl_w_active = True
                        now = time.monotonic()

                        if now - last_release < DEBOUNCE:
                            print("Duplicate suppressed.", flush=True)
                            continue

                        output.write(e.EV_KEY, e.KEY_W, 1)
                        output.write(e.EV_KEY, e.KEY_W, 0)
                        continue

                    elif ctrl_w_active:
                        if event.value == 0:
                            last_release = time.monotonic()
                            ctrl_w_active = False
                        continue

                # Preserve right-tilt tab navigation.
                elif event.code == e.KEY_L:
                    if event.value == 1:
                        output.write(e.EV_KEY, e.KEY_LEFTCTRL, 1)
                        output.write(e.EV_KEY, e.KEY_TAB, 1)
                        output.write(e.EV_KEY, e.KEY_TAB, 0)
                        output.write(e.EV_KEY, e.KEY_LEFTCTRL, 0)
                    continue

            output.write_event(event)

except KeyboardInterrupt:
    print("\nG502 debounce filter stopped.")

finally:
    if output is not None:
        output.close()

    device.close()
