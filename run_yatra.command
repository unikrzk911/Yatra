#!/usr/bin/env bash
# ============================================================
#  Yatra - one-shot setup + run (macOS, Android emulator)
#  Double-click in Finder, or run:  ./run_yatra.command
#  Safe to re-run: every step skips itself if already done.
# ============================================================
set -euo pipefail
cd "$(dirname "$0")"

# ---- Edit these if needed ----------------------------------
FLUTTER="$HOME/development/flutter"
SDK="$HOME/Library/Android/sdk"
AVD="yatra"
CMDLINE_TOOLS_BUILD="15641748"   # commandlinetools-mac-<build>_latest.zip
# ------------------------------------------------------------

# Apple Silicon needs an arm64 emulator image; Intel Macs use x86_64.
if [ "$(uname -m)" = "arm64" ]; then ABI="arm64-v8a"; else ABI="x86_64"; fi
IMG="system-images;android-36;google_apis;$ABI"

fail() { echo; echo "*** $1"; read -r -p "Press Enter to close." _ || true; exit 1; }

echo "[1/8] Prerequisites"
command -v git >/dev/null || fail "git is missing. Run: xcode-select --install"
JAVA_HOME="$(/usr/libexec/java_home -v 17 2>/dev/null)" ||
  fail "JDK 17 is missing. Install it with: brew install --cask temurin@17"
export JAVA_HOME
export ANDROID_HOME="$SDK"
export PATH="$FLUTTER/bin:$SDK/platform-tools:$SDK/cmdline-tools/latest/bin:$SDK/emulator:$PATH"

echo "[2/8] Flutter SDK"
if [ ! -x "$FLUTTER/bin/flutter" ]; then
  mkdir -p "$(dirname "$FLUTTER")"
  git clone --depth 1 -b stable https://github.com/flutter/flutter.git "$FLUTTER"
fi
flutter config --no-analytics --android-sdk "$SDK" >/dev/null

echo "[3/8] Android command-line tools"
if [ ! -x "$SDK/cmdline-tools/latest/bin/sdkmanager" ]; then
  mkdir -p "$SDK/cmdline-tools"
  zip="$(mktemp -t cmdtools).zip"
  curl -fsSL -o "$zip" \
    "https://dl.google.com/android/repository/commandlinetools-mac-${CMDLINE_TOOLS_BUILD}_latest.zip"
  unzip -q -o "$zip" -d "$SDK/cmdline-tools"
  rm -rf "$SDK/cmdline-tools/latest"
  mv "$SDK/cmdline-tools/cmdline-tools" "$SDK/cmdline-tools/latest"
  rm -f "$zip"
fi

echo "[4/8] Android SDK licences - read them and answer y"
flutter doctor --android-licenses

echo "[5/8] Android SDK packages (~3-4 GB first time)"
sdkmanager platform-tools emulator "platforms;android-36" "platforms;android-37.0" \
  "build-tools;36.0.0" "ndk;28.2.13676358" "$IMG"

echo "[6/8] Dart packages"
flutter pub get

echo "[7/8] Device"
adb start-server >/dev/null 2>&1
if ! adb devices | grep -q "device$"; then
  if [ ! -d "$HOME/.android/avd/$AVD.avd" ]; then
    echo no | avdmanager create avd -n "$AVD" -k "$IMG" -d pixel_7
  fi
  echo "Starting emulator \"$AVD\" (first boot can take a few minutes)..."
  nohup emulator -avd "$AVD" >/dev/null 2>&1 &
  adb wait-for-device
  until [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do
    sleep 3
  done
fi

echo "[8/8] Launching Yatra..."
flutter run
