# shot-upload

Screenshot → upload to **your own storage** → link copied to clipboard.
For Ubuntu / GNOME on Wayland. Uses GNOME's own area selection, so it works on every monitor,
even with different scales (e.g. 100% external + 125% laptop). Annotating is done with
[Gradia](https://github.com/AlexanderVanhee/Gradia).

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/questbibek/shot-upload/main/install.sh | bash
```

## Shortcuts

| Keys | Action |
|---|---|
| `Print` | GNOME screenshot (area / window / screen, copied to clipboard and saved to `~/Pictures/Screenshots`) |
| `Super+Shift+S` | Gradia: select an area, then annotate (arrows, text, blur…), copy or save |
| `Super+Shift+U` | Select an area → upload → link on clipboard |

Earlier versions used Flameshot, whose selection only works on one monitor under Wayland with
mixed scaling. Re-running the installer removes its shortcuts and autostart entry.

## Providers

Choose in the setup wizard (`shot-setup`, or first press of `Super+Shift+U`):

- Cloudflare R2, AWS S3, Backblaze B2, Wasabi, MinIO, any S3-compatible (via rclone)
- Cloudinary (unsigned upload preset)

The wizard does a test upload and checks the public link before saving.
Files get random names (`20261217-143022-k3x9q2m8a1zp.png`), so links aren't guessable.

## Commands

```bash
shot          # take & upload a screenshot
shot-setup    # (re)configure storage provider
```

Config: `~/.config/shot-upload.conf` · S3 credentials: `~/.config/rclone/rclone.conf` (both `chmod 600`).
