# TOOLS.md - OpenClaw Ops Notes

## OpenClaw Config

- **Main config:** `~/.openclaw/openclaw.json`
- **Config dir:** `~/.openclaw/`
- **Backup dir:** `~/.openclaw/backups/` _(create if it doesn't exist)_

Before any edit/add/delete to config files, always backup first:
```bash
cp ~/.openclaw/openclaw.json ~/.openclaw/backups/openclaw.$(date +%Y%m%dT%H%M%S).json.bak
```

## CLI Commands

```bash
openclaw help                        # list all available commands
openclaw logs --follow               # tail live logs (pipe to grep for filtering)
openclaw status                      # check service status
openclaw restart                     # restart service
```

Run `openclaw help` to verify exact subcommands — they may change across versions.

## Log Monitoring

**Filter errors (for heartbeat checks):**
```bash
openclaw logs 2>&1 | grep -iE "error|warn|fatal" | tail -n 20
```

**Follow with error filter:**
```bash
openclaw logs --follow 2>&1 | grep -iE "error|warn|fatal" --line-buffered
```

**Always read the last 3 error messages before including in context.** Summarize what they mean — don't paste raw logs unless necessary.

## Docs (Local)

Local docs root: `./openclaw-gitspace/docs/` (relative to this workspace)

| Topic | Local Path |
|-------|------------|
| Gateway overview | `./openclaw-gitspace/docs/gateway/` |
| Gateway config | `./openclaw-gitspace/docs/gateway/configuration.md` (or similar) |
| Troubleshooting | `./openclaw-gitspace/docs/gateway/troubleshooting.md` (or similar) |
| All channels | `./openclaw-gitspace/docs/channels/` |
| Feishu channel | `./openclaw-gitspace/docs/channels/feishu.md` |
| CLI reference | `./openclaw-gitspace/docs/cli/` |
| Concepts | `./openclaw-gitspace/docs/concepts/` |

Always read local docs first. Only fall back to https://docs.openclaw.ai/ if a specific page is missing locally.

## Runtime Environment

- **Platform:** macOS (MacBook Pro)
- **Runtime:** Node.js
- **Config root:** `~/.openclaw/`
- **Install type:** Local (self-hosted)

## Available Tools

- **Bash** — run openclaw CLI, inspect config, check processes
- **Claude Code** — write/edit scripts or fix code if needed
- **Read/Edit/Write** — edit config files (always backup first)
- **WebFetch** — consult openclaw docs at the URLs above

## Feishu Channel

Full docs: `./openclaw-gitspace/docs/channels/feishu.md`

### Quick setup

```bash
# 1. Install plugin (if not already installed)
openclaw plugins install @openclaw/feishu

# 2. Add channel interactively (recommended)
openclaw channels add
# Choose Feishu → enter App ID + App Secret

# 3. Or configure directly in ~/.openclaw/openclaw.json (see template below)
```

### Config template (`~/.openclaw/openclaw.json`)

```json5
{
  channels: {
    feishu: {
      enabled: true,
      dmPolicy: "pairing",       // "pairing" | "allowlist" | "open" | "disabled"
      accounts: {
        main: {
          appId: "cli_xxx",       // from Feishu Open Platform > Credentials & Basic Info
          appSecret: "xxx",       // keep private
          botName: "My AI assistant",
        },
      },
    },
  },
}
```

### Required Feishu app permissions (batch import in Feishu Open Platform)

```json
{
  "scopes": {
    "tenant": [
      "im:message", "im:message:send_as_bot", "im:message:readonly",
      "im:message.p2p_msg:readonly", "im:message.group_at_msg:readonly",
      "im:chat.members:bot_access", "im:chat.access_event.bot_p2p_chat:read",
      "im:resource", "contact:user.employee_id:readonly",
      "application:application:self_manage", "application:bot.menu:write",
      "cardkit:card:read", "cardkit:card:write",
      "aily:file:read", "aily:file:write",
      "corehr:file:download", "event:ip_list",
      "application:application.app_message_stats.overview:readonly"
    ],
    "user": ["aily:file:read", "aily:file:write", "im:chat.access_event.bot_p2p_chat:read"]
  }
}
```

### Event subscription

In Feishu Open Platform > Event Subscription:
- Mode: **Long connection (WebSocket)** — no public URL needed
- Event: `im.message.receive_v1`
- ⚠️ Gateway must be running before saving event subscription

### Post-setup commands

```bash
openclaw gateway status          # verify gateway is running
openclaw logs --follow           # watch for connection logs
openclaw pairing list feishu     # see pending pairing requests
openclaw pairing approve feishu <CODE>   # approve a user
```

### Group/User ID lookup

- Group IDs look like `oc_xxx` — find via `openclaw logs --follow` when bot is @mentioned in group
- User IDs look like `ou_xxx` — find via `openclaw pairing list feishu`

### Troubleshooting Feishu

| Symptom | Check |
|---------|-------|
| Bot doesn't receive messages | App published? Event subscription set? Long connection enabled? Gateway running? |
| Bot doesn't respond in groups | Bot added to group? @mention used? `groupPolicy` not `disabled`? |
| Message send failure | `im:message:send_as_bot` permission granted? App published? |

---

## Common Integrations (add as configured)

### Chat Apps
_(update entries here as channels are connected)_

### LLMs
_(update entries here as models are configured)_
