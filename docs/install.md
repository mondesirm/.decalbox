# Installing config and theme on the Pi

## 1. Render the config
```bash
cp .env.example .env        # fill it in (values from the Project store / school ops)
scripts/apply-secrets.sh    # writes build/recalbox.conf (gitignored)
```

## 2. Copy to the Recalbox
Back up the original first: `scp root@recalbox.local:/recalbox/share/system/recalbox.conf ../recalbox.conf.bak` (keep backups outside the repo: they hold real secrets).

Over SFTP/SCP (user `root`, you will be prompted for the password):
```bash
scp build/recalbox.conf root@recalbox.local:/recalbox/share/system/recalbox.conf
scripts/install-theme.sh                   # or: scp -r themes/decode-arcade root@recalbox.local:/recalbox/share/themes/
```
Use the IP address if `recalbox.local` does not resolve (school networks often block mDNS).

Over USB/SD: plug the SD card (or USB drive set as `SHARE`) into a computer and copy `build/recalbox.conf` to `system/recalbox.conf` and `themes/decode-arcade/` to `themes/`. The `SHARE` partition exists only after the first boot.

Prefer merging the template lines into the generated `recalbox.conf` rather than overwriting it wholesale, because the template is not a complete file.

## 3. Activate
Reboot, then `START > USER INTERFACE SETTINGS > THEME > THEME SET > decode-arcade` (or rely on `emulationstation.theme.folder`). Theme errors are logged to `themes.log`.
