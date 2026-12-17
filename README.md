# shot-upload

Screenshot → annotate → upload to **your own storage** → link copied to clipboard.
Built on [Flameshot](https://flameshot.org) for Ubuntu / GNOME (Wayland & X11).

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/questbibek/shot-upload/main/install.sh | bash
```

## Shortcuts

| Keys | Action |
|---|---|
| `Print` | Flameshot (annotate, copy, save, Imgur) |
| `Super+Shift+S` | Flameshot |
| `Super+Shift+U` | Screenshot → annotate → **Enter** → upload → link on clipboard |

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
