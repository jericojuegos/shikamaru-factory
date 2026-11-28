---
name: shika
description: >-
  Project GPS, Step-by-Step Router & Brain Doctor (/shika) for shikamaru-factory
  projects. Inspects repo state (uninitialized, brownfield, Wave 0 scaffold, active
  wave, verification, or post-ship), audits .agents/ and docs/ hygiene for weird,
  legacy, or conflicting files/folders, and tells you the exact next command
  (/blueprint, /dispatch, /verify, /ship, or /observe). Use whenever the user invokes
  /shika or asks what step to run next.
---

# 🧭 Skill: Factory Project GPS & Brain Doctor (`/shika`)

**Purpose:** Zero-memorization entry point and **Brain Hygiene Check** for **Closed-Loop Software Factory (`shikamaru-factory`)**. Type **`/shika`** anytime to verify `.agents/` + `docs/` health and get the single next command.

*(Note: If the user passes an external `<target-path>` outside this repo that is uninitialized or uses another Master Brain, check `C:\Users\Jerico\.gemini\config\skills\shika\SKILL.md` if present to offer all 3 Master Brains.)*

---

## Step 1 — Inspect Factory State & Run Brain Hygiene Audit

1. **Factory State:**
   - `docs/planning/roadmap.md` (`[x]` Shipped, `[>]` Active, `[ ]` Pending)
   - `docs/planning/telemetry.md` & `docs/planning/issues.md` (`BLOCKED` 3-strike items)
   - Active or next feature `docs/specs/<NN-feature-slug>/` (`spec.md`, `evidence/*.png`)
   - `git branch --show-current` and `git status --short`

2. **Brain Doctor Hygiene Audit (`.agents/` & `docs/`):**
   - **`.agents/` Strict Check:** Canonical Factory subfolders are **only** `rules/`, `skills/`, and `scripts/` (plus `templates/` only inside the Master Factory repo itself). Flag `⚠️ .agents/ Drift` if:
     - Legacy root `.agent/` exists, or `.agents/{workflows,roles,knowledge,planning,specs}` exist
     - Multi-engine collision: `execution-protocol.md` or `kitchen-protocol.md` exists alongside `factory-protocol.md`
     - Foreign skills exist in `.agents/skills/` outside Factory (`shika`, `intake`, `blueprint`, `dispatch`, `verify`, `ship`, `observe`)
   - **`docs/` Safe Check (Warn & Confirm Only — NEVER Auto-Delete):** Canonical Brain entries are `INDEX.md`, `foundation/`, `planning/`, `specs/`, `design-reference/` *(plus optional `audits/`)*. Flag `⚠️ docs/ Hygiene Warning` if legacy paths (`docs/knowledge/`, `docs/foundation/spec.md`) or unexpected folders/files exist in `docs/`. Never delete `docs/` files without explicit user confirmation (offer **Migrate**, **Keep/Ignore**, or **Remove**).

---

## Step 2 — Output the `/shika` GPS Card & Route

| Detected State | Exact Next Command | Why |
| :--- | :--- | :--- |
| **No `roadmap.md` (New or Brownfield Repo)** | **`/blueprint`** | Auto-detects/selects stack, tailors `stack-rules.md`, compiles Wave Matrix + `spec.md`. |
| **Files in `docs/design-reference/` (or `docs/foundation/design-reference/`) + missing `design-system.md`** | **`/intake`** | Extracts visual tokens into `docs/foundation/design-system.md` & syncs `roadmap.md` waves. |
| **`00-scaffold` is `[ ]`** | **`/dispatch 00-scaffold`** | Installs base app, CI, and 0-Token Mechanical Architecture Linter. |
| **Next `[ ]` Feature missing `spec.md`** | **`/blueprint <NN-feature-slug>`** | Compiles unified EARS `spec.md` with disjoint `Touches` zone. |
| **Unblocked Wave `[ ]` ready with `spec.md`** | **`/dispatch Wave <N>`** *(or `/dispatch <slug>`)* | Dispatches parallel isolated subagents for the wave. |
| **Feature `[>]` built, needs verification** | **`/verify <NN-feature-slug>`** | Runs Mechanical Linter, EARS proof, Browser QA (`evidence/*.png`), and telemetry. |
| **Feature verified (`PASS`), ready to ship** | **`/ship <NN-feature-slug>`** | Path-scoped atomic commit, marks `[x]`, creates PR + walkthrough. |
| **Wave complete (all features `[x]`)** | **`/observe`** | Harvests telemetry/strikes to upgrade linters & templates. |

```markdown
## 🧭 `/shika` Project GPS: [Project Name]
- **Engine:** `shikamaru-factory` · **Branch:** `[git branch]`
- **Brain Health:** `[✅ CLEAN | ⚠️ HYGIENE WARNING: <list .agents/ or docs/ anomalies>]`
- **Progress:** `[X] Shipped · [Y] Active · [Z] Pending`
- **Current Focus:** `[Active [>] feature/wave or next unblocked [ ] wave, or Uninitialized]`

👉 **Next Command:** `/<exact-command>`
*(Reply `go` to run it now, or `clean` if Brain Health flagged `.agents/` / `docs/` drift — runs `sync-factory.ps1 -Clean` for `.agents/` and asks before touching `docs/`.)*
```

---

## Creator / Vibe Mode (Zero-Jargon Autopilot)

- **Trigger:** Activated when the user runs `/shika simple` OR speaks in plain non-technical language (no coding or architecture jargon).
- **Zero Technical Jargon:** Hide internal stack/architecture terms (`wp-hexagonal`, `PSR-4`, `EARS`, `Touches`), raw file paths, and command memorization. Present progress as 3 plain-English milestones: `1. Previewing your design` -> `2. Building & testing` -> `3. Ready to use`.
- **Smart Silent Defaults:** Automatically select the optimal engine, stack, security posture, and UI conventions (e.g., Native WP Submenus for 3+ admin sections; single hub + tabs for 1-screen dashboards) without quizzing the user.
- **Visual-First Mockup Approval:** Show an interactive `app-mockup.html` / `preview.html` with 1-click style presets before coding; accept plain-English tweaks (*"make it blue"*, *"bigger cards"*) or `"Looks good — build it!"`.
- **Invisible Autopilot Safety Net:** Run all mechanical linters, unit/security tests, and desktop/mobile browser QA silently, then report a plain-English scorecard (`✅ Built, tested on Desktop & Mobile, and verified safe`).
