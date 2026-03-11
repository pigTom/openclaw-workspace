#!/bin/bash
# alarm-830am.sh — 8:30 AM alarm for Bluetooth speaker
export PATH="/usr/local/bin:$PATH"

# Wait a bit for system to fully wake
sleep 5

# Ensure Bluetooth is on
blueutil --power 1 2>/dev/null

# Connect to 小爱音箱-2610 if not already connected
MAC="58-ea-1f-23-c7-38"
if [ "$(blueutil --is-connected "$MAC" 2>/dev/null)" != "1" ]; then
  blueutil --connect "$MAC" 2>/dev/null
  sleep 3
fi

# Switch audio output
SwitchAudioSource -s "小爱音箱-2610" 2>/dev/null

# Speak
say -v Tingting "八点半了，该准备出门了，别迟到。路上注意安全！"

# Log
echo "$(date): 8:30 AM alarm played" >> /tmp/bluetooth-alarms.log