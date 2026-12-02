#!/usr/bin/env bash
# വില്ലേജ് ഓഫീസ് സേവനങ്ങൾ — Linux ഡെസ്ക്ടോപ്പ് ഇൻസ്റ്റാളർ
# https://shinebobby.github.io/village-office/
#
# ഉപയോഗം (Terminal-ൽ):
#   wget -qO- https://shinebobby.github.io/village-office/install-linux.sh | bash
#   (അല്ലെങ്കിൽ ഡൗൺലോഡ് ചെയ്ത ഫയൽ:  bash ~/Downloads/install-linux.sh)
# നീക്കം ചെയ്യാൻ:
#   bash install-linux.sh --uninstall
#
# root / sudo ആവശ്യമില്ല. ഐക്കൺ ഈ ഫയലിനുള്ളിൽ തന്നെയുണ്ട് — ഇന്റർനെറ്റ് ഇല്ലെങ്കിലും ഇൻസ്റ്റാൾ ആകും.

APP_URL="https://shinebobby.github.io/village-office/"
APP_ID="village-office-sevanangal"
APP_NAME="വില്ലേജ് ഓഫീസ് സേവനങ്ങൾ"
APP_COMMENT="വില്ലേജ് ഓഫീസ് സഹായികൾ ഒറ്റ കുടക്കീഴിൽ (ഓഫ്‌ലൈൻ + ഓട്ടോ അപ്‌ഡേറ്റ്)"
# Chrome --app വിൻഡോയുടെ ക്ലാസ്: <host>__<path> (ടാസ്ക്ബാറിൽ ശരിയായ ഐക്കൺ വരാൻ)
WM_CLASS="shinebobby.github.io__village-office"

ICON_DIR="$HOME/.local/share/icons/hicolor/192x192/apps"
APP_DIR="$HOME/.local/share/applications"
ICON_PATH="$ICON_DIR/${APP_ID}.png"
DESKTOP_DIR="$(xdg-user-dir DESKTOP 2>/dev/null)"
[ -n "$DESKTOP_DIR" ] && [ "$DESKTOP_DIR" != "$HOME" ] || DESKTOP_DIR="$HOME/Desktop"

if [ "$(id -u)" = "0" ] && [ -z "$VO_ALLOW_ROOT" ]; then
  echo "⚠ sudo ഇല്ലാതെ, സാധാരണ യൂസറായി തന്നെ ഈ കമാൻഡ് ഓടിക്കുക (ഐക്കൺ നിങ്ങളുടെ ഡെസ്ക്ടോപ്പിൽ വരാൻ)."
  exit 1
fi

if [ "$1" = "--uninstall" ] || [ "$1" = "-u" ]; then
  rm -f "$APP_DIR/${APP_ID}.desktop" "$DESKTOP_DIR/${APP_ID}.desktop" "$ICON_PATH" "$HOME/.local/share/icons/${APP_ID}.png"
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1
  echo "✅ $APP_NAME ഐക്കൺ നീക്കം ചെയ്തു. (നിങ്ങൾ നൽകിയ വിവരങ്ങൾ ബ്രൗസറിൽ അതുപോലെ ഉണ്ടാകും.)"
  exit 0
fi

echo "☂️  $APP_NAME — Linux ഇൻസ്റ്റാളേഷൻ ആരംഭിക്കുന്നു..."
mkdir -p "$ICON_DIR" "$APP_DIR" || { echo "⚠ ഫോൾഡർ ഉണ്ടാക്കാനായില്ല: $APP_DIR"; exit 1; }

# 1. ഐക്കൺ (ഈ ഫയലിനുള്ളിൽ നിന്ന് — ഇന്റർനെറ്റ് വേണ്ട)
base64 -d > "$ICON_PATH" 2>/dev/null <<'ICON_EOF'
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
ICON_EOF
[ -s "$ICON_PATH" ] || { echo "⚠ ഐക്കൺ ഉണ്ടാക്കാനായില്ല — സാധാരണ ഐക്കൺ ഉപയോഗിക്കുന്നു."; ICON_PATH="applications-office"; }

# 2. ആപ്പ് ആയി തുറക്കാൻ പറ്റിയ ബ്രൗസർ (Chrome / Chromium / Edge / Brave — ഓഫ്‌ലൈനും ഓട്ടോ അപ്‌ഡേറ്റും)
BROWSER=""
for b in google-chrome google-chrome-stable chromium chromium-browser microsoft-edge microsoft-edge-stable brave-browser; do
  if command -v "$b" >/dev/null 2>&1; then BROWSER="$b"; break; fi
done
if [ -z "$BROWSER" ] && command -v flatpak >/dev/null 2>&1; then
  for fp in com.google.Chrome org.chromium.Chromium com.microsoft.Edge com.brave.Browser; do
    if flatpak info "$fp" >/dev/null 2>&1; then BROWSER="flatpak run $fp"; break; fi
  done
fi
if [ -n "$BROWSER" ]; then
  EXEC_CMD="$BROWSER --app=${APP_URL}"
  MODE="ആപ്പ് വിൻഡോ ($BROWSER)"
elif command -v firefox >/dev/null 2>&1; then
  EXEC_CMD="firefox --new-window ${APP_URL}"
  MODE="Firefox (പുതിയ വിൻഡോ)"
  NOTE_FF=1
else
  EXEC_CMD="xdg-open ${APP_URL}"
  MODE="സാധാരണ ബ്രൗസർ"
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
Categories=Office;
StartupNotify=true
StartupWMClass=${WM_CLASS}
"

# 3. ആപ്പ് മെനുവിൽ
MENU_FILE="$APP_DIR/${APP_ID}.desktop"
printf '%s' "$DESKTOP_CONTENT" > "$MENU_FILE" && chmod +x "$MENU_FILE"

# 4. ഡെസ്ക്ടോപ്പിൽ (വിശ്വസനീയം എന്ന് അടയാളപ്പെടുത്തി — ഉടനെ തുറക്കാൻ)
DESK_OK=""
mkdir -p "$DESKTOP_DIR" 2>/dev/null
if [ -d "$DESKTOP_DIR" ]; then
  DESK_FILE="$DESKTOP_DIR/${APP_ID}.desktop"
  if printf '%s' "$DESKTOP_CONTENT" > "$DESK_FILE"; then
    chmod +x "$DESK_FILE"
    command -v gio >/dev/null 2>&1 && gio set "$DESK_FILE" metadata::trusted true >/dev/null 2>&1
    DESK_OK=1
  fi
fi

# 5. മെനു / ഐക്കൺ പുതുക്കൽ
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$HOME/.local/share/icons/hicolor" >/dev/null 2>&1

echo ""
echo "✅ ഇൻസ്റ്റാളേഷൻ പൂർത്തിയായി!"
[ -n "$DESK_OK" ] && echo "   • ഡെസ്ക്ടോപ്പിൽ ☂️ ഐക്കൺ: $DESKTOP_DIR"
echo "   • ആപ്പ് മെനുവിലും “$APP_NAME” എന്ന് തിരഞ്ഞാൽ കിട്ടും"
echo "   • തുറക്കുന്നത്: $MODE"
echo ""
echo "💡 Ubuntu-ൽ ഡെസ്ക്ടോപ്പ് ഐക്കൺ ആദ്യമായി തുറക്കുന്നില്ലെങ്കിൽ: ഐക്കണിൽ Right-Click → “Allow Launching”."
if [ -n "$NOTE_FF" ]; then
  echo "💡 ഈ കമ്പ്യൂട്ടറിൽ Firefox മാത്രമേയുള്ളൂ. Google Chrome ഇൻസ്റ്റാൾ ചെയ്ത ശേഷം ഈ കമാൻഡ് ഒരിക്കൽ കൂടി"
  echo "   ഓടിച്ചാൽ ആപ്പ് സ്വന്തം വിൻഡോയിൽ തുറക്കും, ഇന്റർനെറ്റ് ഇല്ലാതെയും പ്രവർത്തിക്കും."
fi
exit 0
