---
name: bluetooth-tts
description: Play text-to-speech audio through a Bluetooth device on macOS. Use when user wants to speak/say/play voice content through a Bluetooth speaker or headphones. Automatically switches audio output to the target Bluetooth device before speaking. Supports Chinese and English. Requires blueutil, SwitchAudioSource, and macOS built-in say.
metadata:
  {
    "openclaw":
      {
        "emoji": "🗣️",
        "requires": { "bins": ["blueutil", "SwitchAudioSource"] },
        "install":
          [
            {
              "id": "blueutil",
              "kind": "brew",
              "formula": "blueutil",
              "bins": ["blueutil"],
              "label": "Install blueutil (brew)",
            },
            {
              "id": "switchaudio",
              "kind": "brew",
              "formula": "switchaudio-osx",
              "bins": ["SwitchAudioSource"],
              "label": "Install SwitchAudioSource (brew)",
            },
          ],
      },
  }
---

# Bluetooth TTS (macOS)

Speak text through a Bluetooth audio device using macOS `say`.

## Quick Usage

```bash
bash scripts/bt-speak.sh "<DEVICE_NAME_OR_MAC>" "<TEXT>" [LANG]
```

Examples:

```bash
bash scripts/bt-speak.sh "小爱音箱-2610" "你好，今天天气不错" zh
bash scripts/bt-speak.sh "58-ea-1f-23-c7-38" "Hello world" en
```

## Parameters

| Param | Required | Default | Description |
|-------|----------|---------|-------------|
| DEVICE | ✅ | — | Bluetooth device name or MAC address |
| TEXT | ✅ | — | Text to speak |
| LANG | ❌ | `zh` | `zh` for Chinese, `en` for English |

## How It Works

1. Check if device is connected; if not, attempt to connect
2. Switch audio output to the Bluetooth device via `SwitchAudioSource`
3. Speak text using `say` with the appropriate voice
4. Audio output stays on the Bluetooth device after playback

## Voices

| Language | Voice | Code |
|----------|-------|------|
| Chinese | Tingting (婷婷) | `zh` |
| English | Samantha | `en` |

## Manual Usage (without script)

```bash
# 1. Switch audio output
SwitchAudioSource -s "小爱音箱-2610"

# 2. Speak
say -v Ting-Ting "你好"
```

## Workflow

1. User says "用蓝牙音箱说xxx" → identify device, run bt-speak.sh
2. If device name is ambiguous → list connected devices, ask user to pick
3. If no Bluetooth device connected → prompt user to connect first (use bluetooth-control skill)
