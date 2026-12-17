#!/usr/bin/env bash
# shot-upload installer — Flameshot + shortcuts + upload-to-your-own-storage
# Usage: curl -fsSL https://raw.githubusercontent.com/questbibek/shot-upload/main/install.sh | bash
set -euo pipefail
REPO_RAW="https://raw.githubusercontent.com/questbibek/shot-upload/main"
BIN="$HOME/.local/bin"
say() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }

say "Installing packages (sudo may ask for your password)"
sudo apt-get update -qq
sudo apt-get install -y flameshot wl-clipboard libnotify-bin zenity rclone curl jq

say "Installing shot-upload to $BIN"
mkdir -p "$BIN"
src="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd)/shot-upload"
if [[ -f "$src" ]]; then install -m 755 "$src" "$BIN/shot-upload"
else curl -fsSL "$REPO_RAW/shot-upload" -o "$BIN/shot-upload"; chmod 755 "$BIN/shot-upload"; fi

say "Adding app-menu entry and Flameshot autostart"
mkdir -p "$HOME/.local/share/applications" "$HOME/.config/autostart"
cat > "$HOME/.local/share/applications/shot-upload-setup.desktop" <<DESK
[Desktop Entry]
Name=Screenshot Upload Setup
Comment=Choose where Super+Shift+U screenshots are uploaded
Exec=$BIN/shot-upload --setup
Icon=org.flameshot.Flameshot
Type=Application
Categories=Utility;
DESK
cp -f /usr/share/applications/org.flameshot.Flameshot.desktop "$HOME/.config/autostart/" 2>/dev/null || true

if command -v gsettings >/dev/null && gsettings list-schemas | grep -q org.gnome.settings-daemon.plugins.media-keys; then
  say "Setting GNOME shortcuts: Print, Super+Shift+S (Flameshot), Super+Shift+U (upload)"
  gsettings set org.gnome.shell.keybindings show-screenshot-ui "[]" 2>/dev/null || true
  base=/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings
  add_kb() {  # id name command binding
    local p="$base/$1/" list
    list=$(gsettings get org.gnome.settings-daemon.plugins.media-keys custom-keybindings)
    if [[ "$list" != *"'$p'"* ]]; then
      if [[ "$list" == "@as []" || "$list" == "[]" ]]; then list="['$p']"; else list="${list%]}, '$p']"; fi
      gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "$list"
    fi
    local s="org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$p"
    gsettings set "$s" name "$2"; gsettings set "$s" command "$3"; gsettings set "$s" binding "$4"
  }
  add_kb flameshot  "Flameshot"                         "flameshot gui"          "Print"
  add_kb flameshot2 "Flameshot (Super+Shift+S)"         "flameshot gui"          "<Super><Shift>s"
  add_kb shotupload "Screenshot & upload to my storage" "$BIN/shot-upload"       "<Super><Shift>u"
else
  say "Not GNOME — bind 'flameshot gui' and '$BIN/shot-upload' to keys in your desktop settings"
fi

rc="$HOME/.bashrc"
if ! grep -q "alias shot-setup=" "$rc" 2>/dev/null; then
  say "Adding aliases to $rc (shot, shot-setup)"
  cat >> "$rc" <<'RC'

# shot-upload (Flameshot screenshot -> upload -> link)
export PATH="$HOME/.local/bin:$PATH"
alias shot='shot-upload'
alias shot-setup='shot-upload --setup'
RC
fi

say "Done! Run 'shot-setup' (or press Super+Shift+U) to choose your storage provider."
