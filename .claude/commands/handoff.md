Update the project handoff file so the next session (possibly on a different machine) can resume instantly.

## Steps

### 1. Understand current state
- Run `git log --oneline -10` to see recent commits.
- Run `git status` to check for uncommitted changes.
- Find the handoff file: look for `HANDOFF*.md` in the project root. If multiple exist, use the most recently modified one.
- Read the handoff file to understand its structure — do NOT assume fixed section numbers or names.

### 2. Update session log
- Find the session log section (usually titled "Session log", "開發紀錄", or similar — it's the append-only chronological list).
- Prepend a new entry at the top with: today's date, machine used, what was done, what was decided, what's next.
- Be specific: name files changed, decisions made, blockers hit.

### 3. Update current state / progress section
- Find the section that tracks what's done vs pending (usually a checklist or table).
- Mark newly completed items as done.
- Add any new pending items that emerged this session.

### 4. Verify resume prompt is still accurate
- Find the resume prompt section (usually "Resume prompts" or similar).
- Check if the expected test count, active phase, or priorities have changed.
- Update if stale — the resume prompt is what gets pasted to start the next session cold.

### 5. Commit and push
```bash
git add <handoff file>
git commit -m "docs: handoff update $(date +%Y-%m-%d)"
git push
```

### 6. Confirm
Tell me: "Handoff updated. Next session can resume from: [one sentence summary of where we are]."
