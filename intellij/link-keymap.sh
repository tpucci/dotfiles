#!/usr/bin/env bash
# dotbot can't glob link targets: link the keymap into every installed IntelliJ / Android Studio.
shopt -s nullglob
src="$(realpath "$(dirname "$0")")/dotfiles_keymap.xml"
for d in ~/Library/Application\ Support/JetBrains/IntelliJIdea* ~/Library/Application\ Support/Google/AndroidStudio*; do
  mkdir -p "$d/keymaps" && ln -sfn "$src" "$d/keymaps/dotfiles_keymap.xml"
done
