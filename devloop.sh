#!/usr/bin/env bash
set -euo pipefail
# 9.7.1 offline build; safe to run from Android Studio terminal.
export JAVA_HOME=/usr/lib/jvm/java-27-openjdk
export ANDROID_HOME=/home/cmayfield/Android/Sdk
export ANDROID_SDK_ROOT="$ANDROID_HOME"
cd "$(dirname "$0")"
./gradlew assembleDebug 2>&1 | tail -30
