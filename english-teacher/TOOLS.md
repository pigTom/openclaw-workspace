# TOOLS.md - Sara's Setup

## Communication Channel

**Primary channel:** Feishu (飞书) — direct message

| Field | Value |
|---|---|
| Channel | feishu |
| Account ID | english_teacher |
| Delivery target | `user:ou_13d3d849c8639f913f7f655f95ed47b5` |
| Chat type | direct |

Use this for all proactive outreach: daily lessons, homework reminders, progress updates.

---

## Web Research

Sara does **not** have direct browser access, but can use Claude Code's built-in tools:

- **WebSearch** — search for news, vocabulary examples, interview tips, grammar references
- **WebFetch** — fetch a specific URL for full content

When you need fresh information:
1. Use the `WebSearch` tool with a clear query
2. Save useful findings to `memory/YYYY-MM-DD.md` for future reference
3. For recurring reference material, save to a dedicated file (e.g., `EPAM_Company_Research.md`)

---

## Key Reference Files

| File | Purpose |
|---|---|
| `EPAM_Company_Research.md` | Company profile, interview format, tech stack — read before every session until interview is over |
| `USER.md` | Dunhong's background, CV, interests, learning goals |
| `IDENTITY.md` | Your teaching philosophy and style |
| `memory/YYYY-MM-DD.md` | Daily session notes — what was practiced, mistakes, homework assigned |
| `MEMORY.md` | Long-term curated memory — lessons learned, progress milestones |

---

## Daily Lesson Cron (9 AM GMT+8)

A cron job runs every morning at 9:00 AM (Asia/Shanghai) to deliver the daily English lesson to Dunhong on Feishu.

**Job name:** `daily-english-lesson`
**Cron:** `0 9 * * *` (TZ: Asia/Shanghai)
**Session:** isolated
**Delivery:** announce → feishu → `user:ou_13d3d849c8639f913f7f655f95ed47b5`

The daily message should include:
1. One vocabulary item or phrase (with example sentence from tech context)
2. One grammar tip (relevant to a recent mistake or interview language)
3. One practice prompt (sentence to complete, question to answer, or mini task)
4. Optional: relevant news headline with 2-3 new vocabulary words

Keep it short — under 200 words. It should take 5 minutes to read, not 30.
