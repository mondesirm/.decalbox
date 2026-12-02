# Shared-use hardening (students in school)

Do this before the machine joins the school network. Keep the new passwords outside this repo (Project store / school ops). Key names marked **(verify)** must be checked in the `recalbox.conf` generated on your device.

1. **Change the root/SFTP password.** Default is the public Recalbox default. Set it with `system.default_password` in `recalbox.conf` or the flasher option **(verify which works in 10.1.2)**, then test SSH/SFTP. The template has a commented line using `__ROOT_PASSWORD__`.
2. **Samba: recommended OFF.** The `\\RECALBOX` share is open read/write to the whole network, including students. Disable it (`system.samba.enabled=0` **(verify)**, or the network/services toggle in the menu) and load ROMs by USB/SD, or enable it only while maintaining. Same question for SSH (`system.ssh.enabled`) and the Web Manager on port 80 (`system.manager.enabled`), which have no per-user login **(verify both)**.
3. **Kiosk UI.** `emulationstation.menu=bartop` (reduced) or `none` (game search only) **(verify)**, tested before sealing. Keep SSH as the escape hatch and note how to undo. Optionally `HIDE SYSTEM VIEW`.
4. **Lock favorites** when they are the approved list; keep `SHOW HIDDEN GAMES` and the adult/casino filters off.
5. **Network.** The fallback network is the students' network: expect client isolation or no `recalbox.local`. Prefer the private network for maintenance.
6. **Physical access.** Anyone with the SD card has full control (`SHARE` is readable on any PC). Use a lockable case or service panel. Shut down from the menu or a case button.
7. **Backups** (off the machine): `recalbox.conf`, `themes/`, `gamelist-userdata.ini`, `saves/`.

## Final checks
- [ ] Cold boot joins the primary Wi-Fi unattended; fallback tested by disabling the primary.
- [ ] Root password changed; Samba/SSH/Web Manager decision applied and tested from a second device.
- [ ] AZERTY works in menus; language set.
- [ ] 4 pads/sticks detected, INPUT P1..P4 correct, Hotkey documented on the panel.
- [ ] Kiosk mode tested with a way back in.
- [ ] Theme loads at boot; fallback theme known.
- [ ] Power cut and clean shutdown tested; backups taken.
