#!/bin/bash
# Sonoma Clock — Installer (macOS Monterey / Intel par safe, koi patch nahi)
cd "$(dirname "$0")" || exit 1
SRC_HTML="$PWD/Sonoma Clock.html"
SRC_ICON="$PWD/AppIcon.icns"
APP="$HOME/Applications/Sonoma Clock.app"
DESKTOP_LINK="$HOME/Desktop/Sonoma Clock.app"

echo "==============================================="
echo "  Installing Sonoma Clock..."
echo "==============================================="

if [ ! -f "$SRC_HTML" ]; then
  echo "Ghalti: 'Sonoma Clock.html' is folder mein nahi mili."
  echo "ZIP ko pehle unzip karo, phir installer chalao."
  read -r -p "Band karne ke liye Enter dabao..."
  exit 1
fi

mkdir -p "$HOME/Applications"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$SRC_HTML" "$APP/Contents/Resources/sonoma-clock.html"
if [ -f "$SRC_ICON" ]; then
  cp "$SRC_ICON" "$APP/Contents/Resources/AppIcon.icns"
fi

cat > "$APP/Contents/MacOS/SonomaClock" <<'LAUNCHER'
#!/bin/bash
DIR="$(cd "$(dirname "$0")/.." && pwd)"
HTML="$DIR/Resources/sonoma-clock.html"
if [ -d "/Applications/Safari.app" ]; then
  open -a Safari "$HTML"
else
  open "$HTML"
fi
LAUNCHER
chmod +x "$APP/Contents/MacOS/SonomaClock"

cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleName</key><string>Sonoma Clock</string>
  <key>CFBundleDisplayName</key><string>Sonoma Clock</string>
  <key>CFBundleIdentifier</key><string>com.abdul.sonomaclock</string>
  <key>CFBundleVersion</key><string>1.0</string>
  <key>CFBundleShortVersionString</key><string>1.0</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleExecutable</key><string>SonomaClock</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>LSMinimumSystemVersion</key><string>10.13</string>
  <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST

# Download quarantine hatana taake Gatekeeper tang na kare
xattr -dr com.apple.quarantine "$APP" 2>/dev/null
touch "$APP"

# Desktop par shortcut (symlink)
if [ -e "$DESKTOP_LINK" ] && [ ! -L "$DESKTOP_LINK" ]; then
  echo "Note: Desktop par pehle se 'Sonoma Clock.app' hai, usay chhua nahi."
else
  ln -sfn "$APP" "$DESKTOP_LINK"
  echo "Desktop par shortcut ban gaya."
fi

echo ""
echo "Ho gaya! Sonoma Clock install ho gaya hai:"
echo "  $APP"
echo ""
echo "Ab clock khul raha hai. Fullscreen ke liye screen par click karna."
echo "Bahar aane ke liye Esc dabana."
echo ""
open "$APP"
read -r -p "Ye window band karne ke liye Enter dabao..."
