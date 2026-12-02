# decode-arcade (starter theme)

Minimal EmulationStation/Recalbox theme in the .decode palette (near-black `#0A0A0A`, violet `#5E20F0`, light violet `#B08EFF`, glow `#966CFF`, text `#FDFDFD` / `#DADADA` / `#A0A0A0`, green accent `#22FF17`).

Install to `/recalbox/share/themes/decode-arcade/` (it needs `theme.xml` at its root). See `docs/install.md` in the repo root.

Status: scaffold, not yet validated on a Recalbox 10.1.2 device. Check `themes.log` and compare with a stock theme if a view misbehaves.

## Assets (`art/`)
| File | Use |
|---|---|
| `Logo_Blanc.svg` | `.decode` wordmark for dark backgrounds (header) |
| `Logo_noir.svg` | wordmark for light panels |
| `footer_logo.svg` | alternate logo |
| `icon.png` | 160x160 `.d` icon (system icon, splash) |
| `splash.jpg` | 1200x630 white wordmark on `#5E20F0` (background tint, boot splash base) |

Omitted on purpose: the glass/mirror logo SVGs (about 1.2 MB each, embedded raster). Rasterise to a small PNG before adding them.

Rights: the logo and fonts are public .decode branding; confirm with the school before sharing the theme outside it.
