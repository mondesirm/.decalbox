# .decalbox

Recalbox config, docs and the `decode-arcade` theme for the school .decode arcade machine: a Raspberry Pi 5 running Recalbox 10.1.2 that auto-joins the school Wi-Fi, supports gamepads, arcade sticks and AZERTY keyboards (4 players max), makes ROM transfer easy, limits games for a school audience, and looks like ecole-decode.fr.

The longer step-by-step plan (hardware checklist, phases, caveats) is kept privately by the project owner; the repo docs below are a condensed version without secrets.

## Never commit secrets
Wi-Fi names/keys and the Recalbox root password live only in a gitignored `.env`. Tracked files use these placeholders:

| Secret | Placeholder |
|---|---|
| Primary Wi-Fi SSID | `__WIFI_SSID__` |
| Primary Wi-Fi password | `__WIFI_KEY__` |
| Fallback Wi-Fi SSID | `__WIFI2_SSID__` |
| Fallback Wi-Fi password | `__WIFI2_KEY__` |
| Recalbox root/SFTP password | `__ROOT_PASSWORD__` |

## Layout
```
config/recalbox.conf.template   Wi-Fi, AZERTY/fr, theme, school-hardening stubs
scripts/apply-secrets.sh        .env + template -> build/recalbox.conf (gitignored)
scripts/install-theme.sh        scp the theme to the Pi
themes/decode-arcade/           starter theme (installs to /recalbox/share/themes/)
docs/                           install, inputs, library curation, school hardening
.env.example                    the five variable names, empty
```

## 1. Flash Recalbox
Raspberry Pi Imager: *Choose OS > Emulation and game OS > Recalbox > Raspberry Pi 5* (Recalbox 10.1.2 stable, `recalbox-rpi5_64.img.xz`, do not decompress it). Use the official 27 W PSU and cooling. First boot with Ethernet, a keyboard or pad and the display; let initialisation finish (it creates the `SHARE` partition) and reboot once from the menu.

## 2. Fill the secrets
```bash
cp .env.example .env
```
Fill `WIFI_SSID`, `WIFI_KEY`, `WIFI2_SSID`, `WIFI2_KEY`, `ROOT_PASSWORD` from the project store / school ops. `.env`, `secrets.env` and generated `build/` / `recalbox.conf` are gitignored. If a key has special characters and the network does not join, retry with a backslash before the character.

## 3. Apply the config
```bash
scripts/apply-secrets.sh        # writes build/recalbox.conf
```
Review it, back up the Pi's original `recalbox.conf`, then copy or merge it into `/recalbox/share/system/recalbox.conf` (SFTP, or the `SHARE` partition over USB/SD). Details and theme install: [docs/install.md](docs/install.md).

## 4. School hardening
Recommended for a shared machine: **turn Samba off** (the `\\RECALBOX` share is open read/write to everyone on the network) and load ROMs by USB/SD or SFTP; change the root password; decide on SSH and the Web Manager; consider a kiosk menu. See [docs/school-hardening.md](docs/school-hardening.md). Several `recalbox.conf` key names are marked **(verify)** until checked on a 10.1.2 device.

## Docs
- [docs/install.md](docs/install.md): copy config and theme to the Pi
- [docs/inputs.md](docs/inputs.md): pads, sticks, AZERTY, 4 players
- [docs/library-curation.md](docs/library-curation.md): adding ROMs, hiding systems, filters
- [docs/school-hardening.md](docs/school-hardening.md): hardening and final checks
- [themes/decode-arcade/README.md](themes/decode-arcade/README.md): theme assets and palette

Users supply their own legal ROMs; this repo ships none. Logo assets are .decode branding: confirm usage with the school before sharing the theme outside it.
