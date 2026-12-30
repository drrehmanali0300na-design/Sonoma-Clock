#!/bin/bash
# Sonoma Clock — Uninstall
APP="$HOME/Applications/Sonoma Clock.app"
DESKTOP_LINK="$HOME/Desktop/Sonoma Clock.app"
echo "Sonoma Clock hataya jaye? (y/n)"
read -r jawab
if [ "$jawab" = "y" ] || [ "$jawab" = "Y" ]; then
  rm -rf "$APP"
  if [ -L "$DESKTOP_LINK" ]; then rm -f "$DESKTOP_LINK"; fi
  echo "Ho gaya, Sonoma Clock hat gaya."
else
  echo "Theek hai, kuch nahi hataya."
fi
read -r -p "Band karne ke liye Enter dabao..."
