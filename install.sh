#!/usr/bin/env bash
set -e

BACKUP="$HOME/.config/kde-panel-pills-backup-$(date +%Y%m%d-%H%M%S)"

echo "Backing up current Plasma configuration to:"
echo "$BACKUP"

mkdir -p "$BACKUP"

for file in \
  plasma-org.kde.plasma.desktop-appletsrc \
  plasmashellrc \
  plasmarc
do
  if [[ -f "$HOME/.config/$file" ]]; then
    cp -a "$HOME/.config/$file" "$BACKUP/"
  fi
done

cp -a config/plasma-org.kde.plasma.desktop-appletsrc "$HOME/.config/"
cp -a config/plasmashellrc "$HOME/.config/"
cp -a config/plasmarc "$HOME/.config/"

echo
echo "KDE Panel Pills installed."
echo "Log out and back into Plasma to apply the full layout."
