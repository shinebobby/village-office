#!/usr/bin/env bash
# വില്ലേജ് ഓഫീസ് സേവനങ്ങൾ — Linux Desktop Installer (Auto-Update PWA / App Launcher)
# https://shinebobby.github.io/village-office/

set -e

APP_URL="https://shinebobby.github.io/village-office/"
ICON_URL="https://shinebobby.github.io/village-office/icon-512.png"
APP_ID="village-office-sevanangal"
APP_NAME="വില്ലേജ് ഓഫീസ് സേവനങ്ങൾ"
APP_COMMENT="വില്ലേജ് ഓഫീസ് സഹായികൾ ഒറ്റ കുടക്കീഴിൽ (ഓഫ്‌ലൈൻ + ഓട്ടോ അപ്‌ഡേറ്റ്)"

ICON_DIR="$HOME/.local/share/icons"
APP_DIR="$HOME/.local/share/applications"
ICON_PATH="$ICON_DIR/${APP_ID}.png"
DESKTOP_DIR="$(xdg-user-dir DESKTOP 2>/dev/null || echo "$HOME/Desktop")"
[ -d "$DESKTOP_DIR" ] || DESKTOP_DIR="$HOME/Desktop"

mkdir -p "$ICON_DIR" "$APP_DIR"

echo "☂️  $APP_NAME — Linux ഇൻസ്റ്റാളേഷൻ ആരംഭിക്കുന്നു..."

# 1. Download App Icon
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$ICON_URL" -o "$ICON_PATH"
elif command -v wget >/dev/null 2>&1; then
  wget -q "$ICON_URL" -O "$ICON_PATH"
else
  echo "⚠ curl അല്ലെങ്കിൽ wget കണ്ടെത്താനായില്ല. ഐക്കൺ ഡൗൺലോഡ് ചെയ്യാൻ കഴിഞ്ഞില്ല."
fi

# 2. Detect best browser for standalone app mode (supports auto-updates + offline Service Worker)
EXEC_CMD=""
if command -v google-chrome >/dev/null 2>&1; then
  EXEC_CMD="google-chrome --app=${APP_URL}"
elif command -v google-chrome-stable >/dev/null 2>&1; then
  EXEC_CMD="google-chrome-stable --app=${APP_URL}"
elif command -v chromium >/dev/null 2>&1; then
  EXEC_CMD="chromium --app=${APP_URL}"
elif command -v chromium-browser >/dev/null 2>&1; then
  EXEC_CMD="chromium-browser --app=${APP_URL}"
elif command -v microsoft-edge >/dev/null 2>&1; then
  EXEC_CMD="microsoft-edge --app=${APP_URL}"
elif command -v brave-browser >/dev/null 2>&1; then
  EXEC_CMD="brave-browser --app=${APP_URL}"
elif command -v firefox >/dev/null 2>&1; then
  EXEC_CMD="firefox ${APP_URL}"
else
  EXEC_CMD="xdg-open ${APP_URL}"
fi

DESKTOP_CONTENT="[Desktop Entry]
Version=1.0
Type=Application
Name=${APP_NAME}
GenericName=Village Office Services
Comment=${APP_COMMENT}
Exec=${EXEC_CMD}
Icon=${ICON_PATH}
Terminal=false
Categories=Office;Utility;
StartupNotify=true
StartupWMClass=shinebobby.github.io__village-office_
"

# 3. Install to Applications Menu
MENU_FILE="$APP_DIR/${APP_ID}.desktop"
printf '%s' "$DESKTOP_CONTENT" > "$MENU_FILE"
chmod +x "$MENU_FILE"

# 4. Install to Desktop & mark as trusted so the icon is immediately visible
if [ -d "$DESKTOP_DIR" ]; then
  DESK_FILE="$DESKTOP_DIR/${APP_ID}.desktop"
  printf '%s' "$DESKTOP_CONTENT" > "$DESK_FILE"
  chmod +x "$DESK_FILE"
  if command -v gio >/dev/null 2>&1; then
    gio set "$DESK_FILE" metadata::trusted true 2>/dev/null || true
    gio set "$DESK_FILE" "metadata::trusted" yes 2>/dev/null || true
  fi
fi

# 5. Refresh desktop & icon caches
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" 2>/dev/null || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -f -t "$HOME/.local/share/icons" 2>/dev/null || true

echo ""
echo "✅ ഇൻസ്റ്റാളേഷൻ പൂർത്തിയായി!"
echo "   • ഡെസ്ക്ടോപ്പ് ഐക്കൺ: $DESKTOP_DIR/${APP_ID}.desktop"
echo "   • ബ്രൗസർ മോഡ്: $EXEC_CMD"
echo "   • പുതിയ അപ്‌ഡേറ്റുകൾ GitHub-ൽ നിന്ന് തനിയെ ലഭിക്കും."
echo ""
echo "💡 ശ്രദ്ധിക്കുക: Ubuntu-ൽ ആദ്യമായി ഡെസ്ക്ടോപ്പ് ഐക്കണിൽ ക്ലിക്ക് ചെയ്യുമ്പോൾ"
echo "   തുറക്കുന്നില്ലെങ്കിൽ ഐക്കണിൽ Right-Click → 'Allow Launching' ക്ലിക്ക് ചെയ്യുക."
