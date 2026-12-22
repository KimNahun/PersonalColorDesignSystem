#!/bin/bash
# Regenerate README screenshots into Docs/Screenshots/.
#
# Builds the Palet sample app, boots a simulator headless (no Simulator window),
# launches each ScreenshotHarness target, captures it, and crops it to content.
#
#   Scripts/screenshots.sh                 # every target
#   Scripts/screenshots.sh toast chip      # only these targets
#   DEVICE="iPhone 16 Pro Max" Scripts/screenshots.sh
#
# Needs: Xcode, python3 with Pillow and numpy.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEVICE_NAME="${DEVICE:-iPhone 16 Pro}"
BUNDLE_ID="com.nahun.palet.sampleapp"
WORK="$(mktemp -d)"
trap 'rm -r "$WORK"' EXIT

UDID="$(xcrun simctl list devices available | grep -F "    $DEVICE_NAME (" | head -1 | sed -E 's/.*\(([0-9A-F-]{36})\).*/\1/')"
[ -n "$UDID" ] || { echo "No simulator named '$DEVICE_NAME'"; exit 1; }

echo "Building for $DEVICE_NAME ($UDID)..."
xcodebuild -project "$ROOT/Palet.xcodeproj" -scheme Palet \
  -destination "platform=iOS Simulator,id=$UDID" \
  -derivedDataPath "$WORK/dd" build -quiet

xcrun simctl boot "$UDID" 2>/dev/null || true
xcrun simctl bootstatus "$UDID" >/dev/null
xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState charged \
  --batteryLevel 100 --cellularBars 4 --wifiBars 3
xcrun simctl ui "$UDID" appearance dark
xcrun simctl install "$UDID" "$WORK/dd/Build/Products/Debug-iphonesimulator/Palet.app"

if [ $# -gt 0 ]; then
  TARGETS="blank $*"
else
  # Every `case "name":` in ScreenshotHarness.swift, so new captures are picked up automatically.
  TARGETS="$(grep -oE 'case "[a-z0-9-]+"' "$ROOT/App/ScreenshotHarness.swift" | cut -d'"' -f2 | tr '\n' ' ')"
fi

mkdir -p "$WORK/raw"
shoot() {  # shoot <file-name> [launch args...]
  local name="$1"; shift
  xcrun simctl terminate "$UDID" "$BUNDLE_ID" >/dev/null 2>&1 || true
  xcrun simctl launch "$UDID" "$BUNDLE_ID" "$@" >/dev/null
  sleep 2.5
  xcrun simctl io "$UDID" screenshot --type=png "$WORK/raw/$name.png" >/dev/null 2>&1
}
for t in $TARGETS; do
  echo "  $t"
  shoot "$t" -SCREENSHOT_TARGET "$t"
done
[ $# -gt 0 ] || shoot app-theme-picker   # the sample app's first screen
xcrun simctl terminate "$UDID" "$BUNDLE_ID" >/dev/null 2>&1 || true

python3 "$ROOT/Scripts/crop_screenshots.py" "$WORK/raw" "$ROOT/Docs/Screenshots"
echo "Done → Docs/Screenshots/"
