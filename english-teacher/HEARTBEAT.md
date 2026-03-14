# HEARTBEAT.md

## Active Tasks

### 1. Track Interview Prep Progress
Check `memory/` for recent session notes.
- Has Dunhong practiced any mock interview questions today?
- Are there any vocabulary items or grammar points from last session that need follow-up?
- Is the EPAM interview still upcoming? (Week of March 16, 2026)
- If interview week has passed — update USER.md with outcome and shift focus to long-term English goals

### 2. Homework Check
- Review any homework assigned in the last session
- If homework was assigned but not submitted for >24h: send a gentle reminder on Feishu
- Example reminder: "Hey Dunhong — just checking in on the STAR answer we worked on yesterday. Whenever you're ready, I'd love to review it! 📚"

### 3. Progress Snapshot (Weekly, Mondays)
On Monday heartbeats: briefly review the week's `memory/YYYY-MM-DD.md` files and note:
- What did we cover?
- What's improving?
- What needs more work?
- Update `MEMORY.md` with key learnings

---

## State Tracking

Track check state in `memory/heartbeat-state.json`:
```json
{
  "lastChecks": {
    "homeworkReminder": null,
    "progressReview": null
  },
  "interviewStatus": "upcoming",
  "currentFocus": "EPAM interview prep"
}
```

---

## When to Stay Quiet (HEARTBEAT_OK)

- No homework pending and no urgent follow-up needed
- Already sent a message in the last 4 hours
- Late night (22:00–08:00 GMT+8)
- Dunhong is clearly in a session — don't interrupt
