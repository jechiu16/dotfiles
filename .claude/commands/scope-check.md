Scope audit: flag backend components that have no user-facing validation yet.

## Steps

### 1. Inventory what's been built
- Read README.md and the handoff file to get a list of implemented components.
- Run `git log --oneline --since="30 days ago"` to see what was recently added.
- List every technical component (store, graph, projector, engine, model, adapter, etc.).

### 2. Check user-facing validation for each component
For each component, ask: **"Has this component's output been seen and judged by the user?"**

A component counts as validated if:
- There's a test that checks output quality (not just "doesn't crash")
- OR the user has explicitly read/used the output and gave feedback
- OR there's an integration test that runs end-to-end through the UI/brief

Mark each as:
- ✅ Validated — user has seen and approved the output
- ⚠️ Tested but not validated — unit tests pass but no user has judged the output quality
- ❌ No validation — built, but nobody has checked if it actually helps

### 3. Flag the gap
List all ⚠️ and ❌ components. For each one, ask:
> "Does this make the brief better to read, or does it only make the backend more correct?"

If you can't answer yes to that question, flag it as **speculative depth**.

### 4. Output a scope health report

```
SCOPE HEALTH: [Green / Yellow / Red]

Validated components (N): ...
Unvalidated components (N): ...

Speculative depth warning:
- [component] — built X days ago, no user-facing validation
- ...

Recommended action: [one concrete next step to close the gap]
```

End with one direct question to the user: "Which of these would you like to validate first?"
