# AHN-8 input firmware for Raspberry Pi Pico H

Use **AHN8-Input-F08.0.0.uf2** on the original RP2040 Pico H. This is the USB host firmware. The FPGA project is one directory up.

## Installation on the A25 carrier

1. Switch off and disconnect the carrier. Program the removable Pico off the carrier with its internal J7 host cable disconnected. Save any firmware you wish to retain first.
2. Hold BOOTSEL while connecting the Pico directly to the PC by USB. Release BOOTSEL. Copy the UF2 to RPI-RP2 and allow the board to reboot. The volume disappearing is expected.
3. Disconnect the PC. With the carrier still off, install the Pico with the correct orientation, fit JP3 for normal operation and reconnect the J7 host cable. Never connect the Pico to PC USB while attached to the powered carrier.
4. Follow the A25 power and bank checks before powering the assembly. Start with one low-power wired keyboard on a downstream hub port. GP2 stays low until TinyUSB starts and GP3 indicates that hub reset has released. GP2 then enables hub attach. GP0 transmits UART to FPGA pin 57. GP1 receives from pin 56.
5. The Pico announces keyboard presence and both gamepad states at startup and every 250 ms. A logic analyzer on GP0 should show 1 Mbaud 8N1 frames even with no HID devices attached. If GP3 remains low, check the supervisor, U4 reset and U6 before debugging HID.

## Supported devices

- One USB HID boot keyboard with 8-byte reports, six ordinary keys and eight modifiers. Translation follows the 104 entries in Studio 2.3.2 plus Print Screen and Pause. No typematic generator. Duplicate reports are ignored. Rollover reports retain the preceding key state and signal an error. On unplug the firmware sends releases then a disconnect report.
- Up to two USB HID joysticks or gamepads, assigned in enumeration order to the first free slot. Each interface needs a single joystick or gamepad application with one input report layout. An optional report ID, absolute X/Y, a hat and button usages are recognized. Reports are limited to 64 bytes. Axes use the outer quarters of the logical range. Hat directions run clockwise from up. The parser supports short HID items and up to 15 recognized fields. It skips unrelated data and declines unsupported descriptor structures.
- Default HID buttons 1 through 6 map to B, A, Y, X, L, R. Buttons 9 and 10 map to Select and Start. Other buttons are ignored. Controller labeling varies. The table in pad_report in bridge.c controls this mapping.
- One USB2514B hub, four non-hub device slots and eight HID interfaces are configured. Other devices can consume enumeration slots. Mouse, XInput, Bluetooth and vendor-specific controller initialization are outside this build.

## Rebuild

The supplied binary used Pico SDK 2.2.0, its TinyUSB revision 86ad6e56c1700e85f1c5678607a762cfe3aa2f47, Arm GNU 14.2.1, Ninja and CMake. Install the SDK with its TinyUSB submodule and set PICO_SDK_PATH. From this directory run

```sh
cmake -S . -B build -G Ninja -DPICO_BOARD=pico -DPICO_NO_PICOTOOL=1
cmake --build build
python make_uf2.py build/ahn8_input.bin AHN8-Input-F08.0.0.uf2
```

The conversion script checks the RP2040 image vectors, family ID, addresses and round trip of the payload. Linked library notices are included here. The C translation code can also run on a host through tools/run_input_tests.sh in the parent directory.
