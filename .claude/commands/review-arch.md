Architecture selection review for: $ARGUMENTS

Evaluate the given technology, library, model, or architectural pattern. Be rigorous — the goal is to avoid adopting something that sounds good but fails in practice.

## Steps

### 1. Understand the context
- Read the project's handoff file (`HANDOFF*.md`) and README to understand the current stack and constraints.
- Identify what problem $ARGUMENTS is supposed to solve and what it would replace or complement.

### 2. Research $ARGUMENTS
Use WebSearch to find:
- Latest benchmarks or evaluation papers (prioritize papers from last 12 months)
- Known failure modes or limitations in production
- Alternatives that were evaluated by others for the same problem
- Any evidence of it being used in similar contexts (finance, time series, NLP, etc. — match to this project's domain)

### 3. Evaluate from three angles

**Accuracy / performance**
- What does the evidence say about quality in this domain?
- Are there benchmark results that are directly comparable to this project's use case?
- Are there counter-examples or papers showing it fails?

**Maintenance cost**
- Dependency weight, license, update frequency
- How hard is it to replace later if it underperforms?

**Architectural fit**
- Does it integrate cleanly with the existing stack?
- Does it introduce a new paradigm that conflicts with existing design decisions?
- Would adopting it require significant refactoring elsewhere?

### 4. Output a decision

Format:
```
RECOMMENDATION: [Adopt / Reject / Defer]

Why: [2–3 sentences, the core reason]

Key evidence: [1–2 papers or benchmarks that drove the decision]

If Reject — better alternative: [what to use instead and why]
If Defer — trigger condition: [what would need to be true to revisit this]
```

Be direct. If the evidence is mixed, say so and give a lean. Do not hedge everything.
