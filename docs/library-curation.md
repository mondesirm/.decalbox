# Library workflow and curation

Current decision: all systems enabled, preinstalled games kept. Users supply their own legal ROMs (owned, self-dumped, homebrew or public domain). Recalbox does not provide ROM sources.

## Transfer methods

| Method | How | Notes |
|---|---|---|
| SD or USB drive | Copy to `roms/<system>/` from a computer (`SHARE` is exFAT) | Best for bulk loads and when Samba is disabled. Rescanned at boot unless `DO NOT SCAN NEW GAMES` is on. |
| SFTP/SCP | `scp game.zip root@recalbox.local:/recalbox/share/roms/snes/` (port 22, user `root`) | Also for `/boot/` and hidden files. No FTP. |
| Samba | Windows `\\RECALBOX`, macOS/Linux `smb://recalbox.local`, then `share/roms/<system>/` | Open read/write, no password. Recommended OFF in school, see `school-hardening.md`. |
| Web Manager | `http://recalbox.local/` | Browse and configure only: it cannot upload ROMs. |

Each `roms/<system>/` folder has a `_readme.txt` with accepted formats and BIOS needs; `START > BIOS CHECKING` lists missing BIOS.

## Later: curation checklist
1. **Add ROMs:** copy into `roms/<system>/`, then `START > SYSTEM-LISTS & GAMELISTS SETTINGS > UPDATE GAMES LISTS` (or reboot).
2. **Organise:** one system per folder; subfolders per theme or age rating are fine. Keep a vault outside `roms/` (for example `/recalbox/share/roms_vault/`) for games not yet approved.
3. **Hide systems:** `START > SYSTEM-LISTS & GAMELISTS SETTINGS > SHOW SYSTEMS`, or `<system>.ignore=1` in `recalbox.conf` (for example `atomiswave.ignore=1`).
4. **Remove games:** delete the files from `roms/<system>/`, then update game lists. To only hide: `EDIT GAME > HIDDEN` with `SHOW HIDDEN GAMES` off.
5. **Content filters** (same menu): keep `SHOW ADULT GAMES` and `SHOW MAHJONG AND CASINO GAMES` off (they depend on scraped metadata, so scrape first). Also available: `SHOW PREINSTALLED GAMES`, `SHOW ONLY FAVORITES`, `SHOW ONLY 3+ PLAYERS GAMES`, `SHOW ONLY LATEST VERSION`.
6. **Approved list:** mark approved games as favorites, turn `SHOW ONLY FAVORITES` on and `ENABLE ADDING/REMOVING FAVORITES` off. Favorites live in `gamelist-userdata.ini`: back it up.
7. **Rating:** scrape metadata (`START > SCRAPER`, needs Internet) so age/adult flags exist, then review by hand. Filters do not replace human review.
8. **Arcade tidy-up:** `ENABLE AGGREGATED ARCADE SYSTEM` + `HIDE ORIGINAL SYSTEMS` leaves one `ARCADE` entry.
9. **Single-list kiosk:** `HIDE SYSTEM VIEW` in `USER INTERFACE SETTINGS` shows one chosen list.

## Pi 5 notes
Old MAME builds (2003, 2010, 2015) and AdvanceMAME are removed on Pi 5: arcade romsets must match the current MAME/FinalBurn Neo cores (check the folder `_readme.txt`).
