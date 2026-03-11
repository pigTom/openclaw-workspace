#!/bin/bash
# alarm-8am.sh — 8:00 AM alarm for Bluetooth speaker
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
say -v Tingting "早上好，新的一天开始了，记得吃早餐哦。祝你今天一切顺利！"

# Log
echo "$(date): 8:00 AM alarm played" >> /tmp/bluetooth-alarms.log