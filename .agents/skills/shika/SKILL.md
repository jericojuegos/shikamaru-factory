---
name: shika
description: >-
  Project GPS & Step-by-Step Router (/shika) for shikamaru-factory projects. Inspects
  the current repo state (uninitialized, brownfield, Wave 0 scaffold, active wave,
  verification, or post-ship) and tells you the exact next command (/blueprint,
  /dispatch, /verify, /ship, or /observe) so you never have to memorize the workflow.
  Use whenever the user invokes /shika or asks what step to run next.
---

# 🧭 Skill: Factory Project GPS & Router (`/shika`)

**Purpose:** Zero-memorization entry point for **Closed-Loop Software Factory (`shikamaru-factory`)**. Type **`/shika`** at any point to see exactly where you are and what single command to run next.

---

## Step 1 — Inspect Current Factory State

Check these paths in order:
1. `docs/planning/roadmap.md` (Dependency Wave Matrix: count `[x]` Shipped, `[>]` Active, `[ ]` Pending)
2. `docs/planning/telemetry.md` & `docs/planning/issues.md` (check for `BLOCKED` 3-strike items)
3. Active or next feature folder `docs/specs/<NN-feature-slug>/` (check if `spec.md` and `evidence/*.png` exist)
4. `git branch --show-current` and `git status --short`

---

## Step 2 — Output the `/shika` GPS Card & Single Next Command

Determine the exact factory state:

| Detected State | Exact Next Command | Why |
| :--- | :--- | :--- |
| **No `roadmap.md` (New or Brownfield Repo)** | **`/blueprint`** | Auto-detects/selects stack, tailors `stack-rules.md`, compiles Wave Matrix + `spec.md`. |
| **`00-scaffold` is `[ ]`** | **`/dispatch 00-scaffold`** | Installs base app, CI, and 0-Token Mechanical Architecture Linter. |
| **Next `[ ]` Feature missing `spec.md`** | **`/blueprint <NN-feature-slug>`** | Compiles unified EARS `spec.md` with disjoint `Touches` zone. |
| **Unblocked Wave `[ ]` ready with `spec.md`** | **`/dispatch Wave <N>`** *(or `/dispatch <slug>`)* | Dispatches parallel isolated subagents for the wave. |
| **Feature `[>]` built, needs verification** | **`/verify <NN-feature-slug>`** | Runs Mechanical Linter, EARS proof, Browser QA (`evidence/*.png`), and telemetry. |
| **Feature verified (`PASS`), ready to ship** | **`/ship <NN-feature-slug>`** | Path-scoped atomic commit, marks `[x]`, creates PR + walkthrough. |
| **Wave complete (all features `[x]`)** | **`/observe`** | Harvests telemetry/strikes to upgrade linters & templates, then `/blueprint` next wave. |

Print this compact status card:

```markdown
## 🧭 `/shika` Project GPS: [Project Name]
- **Engine:** `shikamaru-factory` · **Branch:** `[git branch]`
- **Progress:** `[X] Shipped · [Y] Active · [Z] Pending`
- **Current Focus:** `[Active [>] feature/wave or next unblocked [ ] wave, or Uninitialized]`

👉 **Next Command:** `/<exact-command>`
*(Reply `go` and I will run it now.)*
```
