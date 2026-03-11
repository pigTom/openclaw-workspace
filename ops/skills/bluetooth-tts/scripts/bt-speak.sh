#!/bin/bash
# bt-speak.sh — Speak text through a Bluetooth audio device
# Usage: bt-speak.sh <DEVICE_NAME_OR_MAC> <TEXT> [LANG]
# LANG: zh (default) | en

set -euo pipefail

DEVICE="${1:?Usage: bt-speak.sh <DEVICE_NAME_OR_MAC> <TEXT> [LANG]}"
TEXT="${2:?Usage: bt-speak.sh <DEVICE_NAME_OR_MAC> <TEXT> [LANG]}"
LANG="${3:-zh}"

# --- Resolve device ---
# Check if DEVICE looks like a MAC address
if echo "$DEVICE" | grep -qE '^([0-9a-fA-F]{2}[-:]){5}[0-9a-fA-F]{2}$'; then
  MAC=$(echo "$DEVICE" | tr ':' '-')
  # Resolve name from paired list
  BT_NAME=$(blueutil --paired | grep -i "$MAC" | sed 's/.*name: "\(.*\)".*/\1/' 2>/dev/null || echo "")
else
  BT_NAME="$DEVICE"
  # Try to find MAC from paired devices
  MAC=$(blueutil --paired | grep -i "$DEVICE" | head -1 | sed 's/.*address: \([0-9a-f:-]*\),.*/\1/' 2>/dev/null || echo "")
fi

# --- Ensure device is connected ---
if [ -n "$MAC" ]; then
  IS_CONNECTED=$(blueutil --is-connected "$MAC" 2>/dev/null || echo "0")
  if [ "$IS_CONNECTED" != "1" ]; then
    echo "🔗 Connecting to ${BT_NAME:-$MAC}..."
    blueutil --connect "$MAC" 2>/dev/null
    sleep 3
    IS_CONNECTED=$(blueutil --is-connected "$MAC" 2>/dev/null || echo "0")
    if [ "$IS_CONNECTED" != "1" ]; then
      echo "❌ Failed to connect to ${BT_NAME:-$MAC}"
      exit 1
    fi
    echo "✅ Connected."
    sleep 2  # Wait for audio routing to settle
  fi
else
  echo "⚠️  Could not find MAC for '$DEVICE', assuming already connected."
fi

# --- Switch audio output ---
TARGET_NAME="${BT_NAME:-$DEVICE}"
echo "🔊 Switching audio output to: $TARGET_NAME"

# List available outputs and find matching device
MATCH=$(SwitchAudioSource -a -t output 2>/dev/null | grep -i "$TARGET_NAME" | head -1 || echo "")

if [ -z "$MATCH" ]; then
  echo "⚠️  '$TARGET_NAME' not found in audio outputs. Available outputs:"
  SwitchAudioSource -a -t output 2>/dev/null
  echo ""
  echo "Attempting to speak anyway (audio may play on current output)..."
else
  SwitchAudioSource -s "$MATCH" 2>/dev/null
  echo "✅ Audio output set to: $MATCH"
fi

# --- Select voice ---
case "$LANG" in
  zh|zh-CN|chinese)
    VOICE="Tingting"
    ;;
  en|en-US|english)
    VOICE="Samantha"
    ;;
  *)
    VOICE="Ting-Ting"
    ;;
esac

# --- Speak ---
echo "🗣️ Speaking (voice: $VOICE): $TEXT"
say -v "$VOICE" "$TEXT"

echo "✅ Done."
