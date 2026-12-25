#!/usr/bin/env bash
# Builds the APK of this port (PAL En/Es/Nl/Sv disc): out/takedawn-vk11-android-arm64.apk
# First: tools/android/fetch-deps.sh once, then BO3_REGION=PAL-ENSV ./regen.sh with your own disc (docs/building.md).
set -euo pipefail
cd "$(dirname "$0")"; N=${1:-1}
export XBOXRECOMP_DIR=$PWD/xboxrecomp ANDROID_HOME=${ANDROID_HOME:-$HOME/Android/sdk}
export BO3_ANDROID_TURNIP=0 BO3_ANDROID_PROGRAMS=PAL-ENSV BO3_ANDROID_INSTALLER_FROM=main_ensv
export BO3_ANDROID_APP_ID=io.github.xenophobentx.takedawn.vk11 BO3_ANDROID_APP_LABEL="Takedawn VK1.1 #$N" BO3_ANDROID_APK_TAG=-vk11
export BO3_ANDROID_VERSION_SUFFIX="-vk11.$N" TAKEDAWN_ANDROID_BUILD=$N
tools/android/build-apk.sh
