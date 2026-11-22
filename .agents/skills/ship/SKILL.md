---
name: ship
description: >-
  Finalize a verified feature or completed wave: update docs/planning/roadmap.md ([>] -> [x]),
  sync docs/planning/telemetry.md, create 1 atomic path-scoped Git commit per verified feature,
  and output an evidence-backed Pull Request summary with the Online Run Telemetry Scorecard.
  Use after /verify passes or when the user invokes /ship.
---

# 🚢 Skill: Automated Path-Scoped Commit & PR Pipeline (`/ship`)

**Purpose:** Package verified agent work into clean, auditable, path-scoped Git commits and evidence-backed Pull Requests with zero cross-feature contamination.

---

## Step 1 — Pre-Ship Gate Check

1. Confirm `docs/specs/<NN-feature-slug>/spec.md` (Section 4) has `100%` of its EARS rows marked `[x]` with populated `Evidence / Proof` citations (and `docs/specs/<NN-feature-slug>/evidence/*.png` exists for any UI feature).
2. Confirm the **Online Run Telemetry Scorecard** row for `<NN-feature-slug>` has been appended to `docs/planning/telemetry.md`.

---

## Step 2 — Sync `docs/planning/roadmap.md` & `AGENTS.md`

1. Mark `<NN-feature-slug>` as complete (`[x]`) in `docs/planning/roadmap.md`.
2. Update `AGENTS.md` active stage/wave pointer if a full wave or phase just finished.

---

## Step 3 — Create Atomic, Path-Scoped Git Commit (Never `git add .` Across Unverified Files)

Stage **only** the feature's assigned `Touches` Isolation Zone paths, its `docs/specs/<NN-feature-slug>/` bundle, and the updated planning/telemetry files (respecting `.git/info/exclude` stealth exclusions if active):

```bash
git add <Touches-paths> docs/specs/<NN-feature-slug>/ docs/planning/roadmap.md docs/planning/telemetry.md
git commit -m "feat(<NN-feature-slug>): <concise summary> (Req 1.1-X.Y)"
```

---

## Step 4 — Output Evidence-Backed PR & Telemetry Summary (With Optional `gh pr create`)

If the feature was ingested from a GitHub Issue (`/blueprint #<issue-id>`) or when pushing a feature branch for review, include `Closes #<issue-id>` in the commit/PR body (and run `gh pr create --title "feat(<NN-feature-slug>): <title>" --body "<Evidence & Telemetry Summary>"` when requested or on team/CI-protected repos):

```markdown
## 🚢 Shipped: `<NN-feature-slug>` — [Feature Title]

- **Branch / Commit:** `feat/<NN-feature-slug>` (`<commit-hash>`) · **Closes:** `[#<issue-id> / N/A]`
- **Touches (Isolation Zone):** `<list of directories>`
- **Verification Proof:** [`docs/specs/<NN-feature-slug>/uat.md`](docs/specs/<NN-feature-slug>/uat.md) + `evidence/*.png`
- **Online Telemetry:** `Strikes: [0/3] · First-Pass: [YES/NO] · Mechanical Violations: 0 · Evidence: 100%`
- **Next Unblocked Wave in `roadmap.md`:** `[list next ready features or run /observe to harvest factory improvements]`
```
