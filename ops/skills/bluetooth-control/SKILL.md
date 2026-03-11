---
name: bluetooth-control
description: Search, connect, and disconnect Bluetooth devices on macOS. Use when user wants to list paired/connected devices, search for nearby devices, connect or disconnect a Bluetooth device, or check Bluetooth power status. Requires blueutil (brew install blueutil).
metadata:
  {
    "openclaw":
      {
        "emoji": "📡",
        "requires": { "bins": ["blueutil"] },
        "install":
          [
            {
              "id": "brew",
              "kind": "brew",
              "formula": "blueutil",
              "bins": ["blueutil"],
              "label": "Install blueutil (brew)",
            },
          ],
      },
  }
---

# Bluetooth Control (macOS)

Manage Bluetooth devices via `blueutil`.

## Prerequisites

```bash
brew install blueutil
```

## Commands

### Power

```bash
blueutil --power          # check status (1=on, 0=off)
blueutil --power 1        # turn on
blueutil --power 0        # turn off
```

### List devices

```bash
blueutil --paired         # paired devices
blueutil --connected      # currently connected
```

### Search nearby

```bash
blueutil --inquiry 5      # scan for 5 seconds
```

### Connect / Disconnect

```bash
blueutil --connect AA-BB-CC-DD-EE-FF
blueutil --connect AA-BB-CC-DD-EE-FF --wait-connect 10
blueutil --disconnect AA-BB-CC-DD-EE-FF
```

### Check connection status

```bash
blueutil --is-connected AA-BB-CC-DD-EE-FF
```

## Workflow

1. If user says "list devices" → `blueutil --paired` or `--connected`
2. If user says "search devices" → `blueutil --inquiry 5`
3. If user says "connect" → list paired, ask which one, then connect
4. Always confirm device name/MAC with user before connecting unknown devices
