#!/usr/bin/env bash
# Installs just enough of the Android SDK for NetGuard to build and test:
# cmdline-tools, the platform matching app/build.gradle.kts compileSdk, and
# build-tools. Runs once, as the Codespace's postCreateCommand.
set -euo pipefail

SDK_ROOT="${ANDROID_SDK_ROOT:-/opt/android-sdk}"
CMDLINE_TOOLS_VERSION="11076708" # cmdline-tools 17.0 — bump if Google retires this build
COMPILE_SDK="35"
BUILD_TOOLS="35.0.0"

echo "==> Installing Android SDK to ${SDK_ROOT}"
sudo mkdir -p "${SDK_ROOT}/cmdline-tools"
sudo chown -R "$(id -u):$(id -g)" "${SDK_ROOT}"

if [ ! -d "${SDK_ROOT}/cmdline-tools/latest" ]; then
  TMP_ZIP="$(mktemp -d)/cmdline-tools.zip"
  curl -fsSL -o "${TMP_ZIP}" \
    "https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip"
  unzip -q "${TMP_ZIP}" -d "${SDK_ROOT}/cmdline-tools"
  mv "${SDK_ROOT}/cmdline-tools/cmdline-tools" "${SDK_ROOT}/cmdline-tools/latest"
fi

SDKMANAGER="${SDK_ROOT}/cmdline-tools/latest/bin/sdkmanager"
yes | "${SDKMANAGER}" --licenses --sdk_root="${SDK_ROOT}" > /dev/null || true
"${SDKMANAGER}" --sdk_root="${SDK_ROOT}" \
  "platform-tools" \
  "platforms;android-${COMPILE_SDK}" \
  "build-tools;${BUILD_TOOLS}"

chmod +x ./gradlew

echo "==> Done. Try: ./gradlew tasks"
