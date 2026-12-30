#!/bin/bash
# Sonoma Clock — baghair install kiye seedha chalao
cd "$(dirname "$0")" || exit 1
HTML="$PWD/Sonoma Clock.html"
if [ ! -f "$HTML" ]; then
  echo "Ghalti: 'Sonoma Clock.html' nahi mili. ZIP pehle unzip karo."
  read -r -p "Band karne ke liye Enter dabao..."
  exit 1
fi
xattr -d com.apple.quarantine "$HTML" 2>/dev/null
if [ -d "/Applications/Safari.app" ]; then
  open -a Safari "$HTML"
else
  open "$HTML"
fi
echo "Sonoma Clock khul gaya. Fullscreen ke liye screen par click karo, Esc se bahar aao."
