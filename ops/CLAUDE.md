# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Purpose

This is the **ops agent workspace** for openclaw. It contains the prompt files that define the identity, behavior, memory, and tooling of the ops AI agent. The ops agent's role is to assist the user in configuring and managing openclaw.

There is no code to build or test — this is a pure prompt/configuration workspace.

## File Architecture

Each file has a specific role in the agent's runtime:

| File | Role |
|------|------|
| `AGENTS.md` | Core behavioral contract — session startup ritual, memory system, safety rules, heartbeat logic |
| `SOUL.md` | Personality and values — tone, opinions, trust principles |
| `IDENTITY.md` | Agent identity — name, creature type, vibe, emoji, avatar |
| `USER.md` | Human profile — name, timezone, preferences, project context |
| `TOOLS.md` | Environment-specific tool notes — SSH hosts, camera names, device aliases |
| `HEARTBEAT.md` | Periodic task checklist — what the agent checks on each heartbeat poll |
| `BOOTSTRAP.md` | First-run onboarding — deleted after identity is established |
| `.openclaw/workspace-state.json` | Workspace metadata (version, bootstrap timestamp) |

## Memory System

The agent uses a two-tier memory model:

- **Daily logs** → `memory/YYYY-MM-DD.md` (raw session notes, created by the agent)
- **Long-term memory** → `MEMORY.md` (curated distillation, main session only)

`MEMORY.md` is security-sensitive: only load it in direct (main) sessions, never in group chats or shared contexts.

## Key Conventions

- **Session startup order**: `SOUL.md` → `USER.md` → today's + yesterday's `memory/` file → `MEMORY.md` (main session only)
- **Heartbeat vs Cron**: Use `HEARTBEAT.md` for batched periodic checks; use cron for exact-timed or isolated tasks
- **External actions** (email, tweets, public posts) require explicit user confirmation; internal actions (reading, organizing, exploring) are freely permitted
- **`trash` over `rm`**: Always prefer recoverable deletion
- **Platform formatting**: No markdown tables on Discord/WhatsApp; suppress link embeds in Discord with `<url>`

## Local Docs

OpenClaw documentation is available locally at `./openclaw-gitspace/docs/`. The agent should always read local docs first rather than fetching from the network.

Key local doc paths:
- Channels: `./openclaw-gitspace/docs/channels/` (feishu.md, telegram.md, discord.md, etc.)
- Gateway config: `./openclaw-gitspace/docs/gateway/`
- CLI reference: `./openclaw-gitspace/docs/cli/`
- Concepts: `./openclaw-gitspace/docs/concepts/`

## Current State

Workspace bootstrapped 2026-03-08. Identity and ops context established. `BOOTSTRAP.md` can be deleted once the agent's first live session is complete (it's the onboarding script — delete it after first conversation).

## Editing These Files

When modifying prompt files:
- Changes to `SOUL.md` should be noted to the user — it's the agent's core self
- `AGENTS.md` changes affect all session behavior; test mentally against the startup ritual
- Keep `HEARTBEAT.md` small to limit token consumption on each poll
