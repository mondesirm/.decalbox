# Inputs: pads, arcade sticks, AZERTY, 4 players

Items marked **(verify)** are not confirmed on the real hardware yet.

## Keyboard (AZERTY)
- Menu: `START > SYSTEM SETTINGS > KEYBOARD / LANGUAGE`, or in `recalbox.conf` (section E): `system.kblayout=fr`, `system.language=fr_FR`, `system.timezone=Europe/Paris` **(verify exact key names)**. The template in `config/recalbox.conf.template` already sets them.
- The layout applies to the physical keyboard in EmulationStation and the console. Emulated computers (C64, Amstrad...) see a **QWERTY** virtual keyboard through Pad-to-Keyboard (P2K): map by QWERTY positions.
- `F4` quits EmulationStation to the console; `ALT+F2` opens a login prompt (use the changed root password).

## Gamepads (USB, Bluetooth, 2.4 GHz)
1. Most pads (Xbox, DualShock/DualSense, Switch Pro, 8BitDo, Logitech...) work with no setup.
2. Unknown pad: press a button and the visual configurator starts, or `START > CONTROLLER SETTINGS > CONFIGURE A CONTROLLER`. Choose the layout (8BitDo, Xbox, PlayStation, **Arcade joystick 4/6/8 buttons**), press each highlighted button, then long-press to validate.
3. Bluetooth: `CONTROLLER SETTINGS > PAIR BLUETOOTH CONTROLLERS`, with the pad in pairing mode (DS4: Share+PS; Xbox: top pairing button; Switch Pro: SYNC; 8BitDo: PAIR 3 s, D-Input recommended). Reliable limit is about 4 to 5 pads on the built-in adapter.
4. Test with `TEST A CONTROLLER`; fix a stuck pad with `FORGET BLUETOOTH CONTROLLERS` then re-pair. Charge-only USB cables are a common cause of "pad not detected".
5. **4 players:** `CONTROLLER SETTINGS > INPUT P1 ... P4` assigns device to player. Do it once all four are connected and re-check after unplugging or re-pairing. The emulated system limits real players.

The Pi 5 Wi-Fi and Bluetooth share one antenna: with several wireless pads and flaky Wi-Fi, prefer wired pads or a USB Bluetooth dongle. For 4 wired devices, plan USB ports or use a powered hub.

## Arcade sticks and encoders
- **Zero-delay USB encoders** (Zero Delay, Xin-Mo, generic "USB Joystick") appear as a normal USB gamepad: run the visual configurator, pick **Arcade joystick** and press each button as prompted.
- Two-player encoders may show as one device with two players' inputs or as two devices. Check `TEST A CONTROLLER` and the INPUT P1..P4 list. If two sticks share one board and map as one pad, use one board per player pair or Pad-to-Keyboard **(verify on hardware)**.
- **Keyboard-mode encoders** (I-PAC and similar) behave like a keyboard. Map them with the configurator if they register as a controller; otherwise use them as keyboard input. See the XArcade/GPIO/DB9 options in `recalbox.conf` section D **(verify what applies to your board)**.
- **Minimal panels** (no Select/Hotkey): dedicate one button as Hotkey and print it on the panel. Hotkey + B opens the RetroArch menu.
- **Pad-to-Keyboard:** for computer systems add `.p2k.cfg` to a ROM folder (or `<rom>.p2k.cfg`), for example `0:a = space`, `0:start = enter`.
- Keep a one-page cheat sheet of the final map (device, player, Hotkey, Start/Coin) on the cabinet.
