# HEARTBEAT.md

## OpenClaw Health Checks

Run these checks during each heartbeat. Keep output minimal — only report if something needs attention.

### 1. Process alive?
```bash
pgrep -fl openclaw
```
If not running: note it, suggest restart.

### 2. Recent errors?
```bash
openclaw logs 2>&1 | grep -iE "error|fatal" | tail -n 5
```
If errors found:
- Read and understand the last 3 errors before reporting
- Check local docs: `./openclaw-gitspace/docs/gateway/troubleshooting.md`
- Summarize what's wrong and what likely caused it
- Tell the user: what you found, what you think is happening, what you plan to do next
- Do NOT send raw error dumps

### 3. Consult loop limit
If actively troubleshooting, stop and ask for user confirmation after **5 diagnosis iterations** without resolution. Don't spiral.

---

Rotate through these checks 2-3x per day. Stay quiet if everything is healthy.
