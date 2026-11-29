---
name: verify
description: >-
  Run Closed-Loop Factory Verification against docs/specs/<NN-feature-slug>/uat.md:
  Level 1 (Build, Unit/E2E Tests & 0-Token Mechanical Architecture Linter), Level 2
  (EARS Requirement Proof Table), Level 3 (Autonomous flash Browser QA capturing
  docs/specs/<NN-feature-slug>/evidence/*.png & Fresh-Context Blind Diff Arbiter),
  and compute the Online Run Telemetry Scorecard in docs/planning/telemetry.md.
  Use after /dispatch or when the user invokes /verify.
---

# 🧪 Skill: Mechanical Verification, Blind-Diff Arbiter & Online Eval Scorer (`/verify`)

**Purpose:** Combine **Lauren Tan's** deterministic mechanical proof (`architecture.test.*` + `evidence/*.png` screenshots) with **Zach Lloyd's** quantitative **Online Run Telemetry Scorecard** (`docs/planning/telemetry.md`).

---

## Step 1 — Level 1: Deterministic Build, Unit/E2E Tests & 0-Token Mechanical Architecture Linter

1. Execute the stack's deterministic verification suite:
   - **Next.js / TypeScript (`nextjs-supabase`):** `pnpm tsc --noEmit && pnpm test --run && pnpm build` (automatically runs `src/shared/__tests__/architecture.test.ts` in `< 50ms`).
   - **Python / FastAPI (`python-fastapi`):** `uv run ruff check . && uv run pytest` (automatically runs `tests/test_architecture.py`).
   - **WordPress Hexagonal (`wp-hexagonal`):** `php -l` on all touched PHP files + `vendor/bin/phpunit` (automatically runs `tests/Architecture/HexagonalArchitectureTest.php`).
   - **Playwright Golden-Path E2E (If `e2e/*.spec.ts` exists & not inside a parallel subagent):** Run `pnpm test:e2e` (`npx playwright test`) and save 0-token visual screenshots to `docs/specs/<NN-feature-slug>/evidence/*.png`.
   - **Gate & Test-Tamper Immutability Check (`git diff`):** Inspect `git diff --name-only` and `git diff` against `main`/wave base. Automatically **FAIL (`Strike +1`)** if a feature run modified `architecture.test.*` / `test_architecture.py` / `ArchitectureTest.php`, weakened linter/CI configs, added `.skip`/`.only`, deleted pre-existing unit tests, or added unapproved packages to `package.json` / `pyproject.toml` / `composer.json` outside `spec.md`.
2. **Fresh-Context "Blind Diff" Subagent Audit (Eliminates Author Confirmation Bias):**
   - If running in a main session where subagent tools exist (`invoke_subagent` with `TypeName: "research"` in Antigravity, or read-only `task` tool) and the feature modified 3+ code files, spawn a fresh read-only reviewer subagent with zero author memory:
     > *"Read `docs/specs/<NN-feature-slug>/{requirements,design}.md`, `.agents/rules/stack-rules.md`, and inspect the changed files (`<Touches>`). Report ONLY provable `[P0 — Blocker]` or `[P1 — Defect]` issues with exact `file:line` and concrete trigger path. Suppress all `P2` style nitpicks. If zero P0/P1 exist, reply `✅ 0 P0/P1 Findings`."*

---

## Step 2 — Level 2 & 3: EARS Evidence Table & Autonomous First-Pass Browser QA ("Test-Before-Notify")

1. **🚫 Hard Gate — Mandatory Responsive `docs/specs/<NN-feature-slug>/evidence/*.png` & Overlap QA for UI / Admin / Endpoint Features:**
   - Never use the human as a first-pass QA tester. Whenever UI views, components, forms, or interactive routes are touched, drive the real application in a browser (via Playwright `page.screenshot()` or the `flash` `browser` subagent) across at least **Mobile (`390×844`)** and **Desktop (`1440×900`)** viewports (plus **Tablet (`768×1024`)** for complex dashboards).
   - **0-Token DOM Bounding-Box Overlap & Overflow Check:** Verify zero `console.error`, zero `4xx/5xx` failures, zero horizontal overflow (`scrollWidth <= innerWidth`), and zero unintended `getBoundingClientRect()` collisions between fixed/sticky bars, cards, and interactive controls.
   - **Parallel `flash` Critic Fan-Out (Multi-View Waves):** When verifying multi-view UI waves with subagent tools available, fan out parallel `flash` visual critics on the mobile/desktop captures, merge deduplicated `P0/P1` layout defects in the Wave Coordinator thread, self-heal any overlap/clipping, and save clean proof screenshots to `docs/specs/<NN-feature-slug>/evidence/*.png`.
2. Populate every row of the **`Evidence / Proof`** column in `docs/specs/<NN-feature-slug>/spec.md` (Section 4) with exact unit test citations (`feature.test.ts:L24 PASS`) and browser screenshot paths (`./evidence/01-happy-desktop.png`, `./evidence/02-happy-mobile.png`).

---

## Step 3 — Compute & Record Online Run Telemetry Scorecard (`docs/planning/telemetry.md`)

Measure every agent run quantitatively (no "vibes") and append/update a row in `docs/planning/telemetry.md`:

| Metric | How to Score | Target Benchmark |
| :--- | :--- | :--- |
| **`First-Pass Success`** | `YES` if Level 1–3 passed on Attempt 1 (`0` strikes); `NO` if 1+ fix retries were needed | `>= 85%` across waves |
| **`Strikes Used`** | `0/3`, `1/3`, `2/3`, or `3/3 (BLOCKED)` | `0/3` |
| **`Mechanical Linter Violations`** | Count of `architecture.test.*` violations caught & self-healed during the run | `0` at ship |
| **`Evidence Coverage`** | `%` of `uat.md` EARS rows backed by automated test `file:line` + `./evidence/*.png` | `100%` |
| **`Model Tier`** | `Frontier`, `Hybrid/Orchestrator`, or `Fast` | Cost-optimized |

---

## Step 4 — Output the Factory Verification & Telemetry Report

```markdown
## 🧪 Factory Verification & Online Eval Report: `<NN-feature-slug>`
**Result:** `✅ PASS (Ready for /ship)` / `❌ FAIL`

| Online Eval Metric | Score | Detail |
| :--- | :--- | :--- |
| **Level 1 (Build, Unit Tests & Mechanical Linter)** | `✅ PASS` | `0` compiler errors · `0` mechanical architecture violations |
| **Level 2 (EARS Requirements & Evidence Coverage)** | `100% (X/X)` | All rows cited in `uat.md` |
| **Level 3 (Autonomous Browser QA `evidence/*.png`)** | `✅ PASS` | Saved to `docs/specs/<NN-feature-slug>/evidence/` |
| **Blind-Diff Arbiter (`P0 / P1` Defects)** | `0 P0/P1` | Zero blockers or unhandled error matrix paths |
| **Run Telemetry (`docs/planning/telemetry.md`)** | `Strikes: 0/3` | First-Pass Success: `YES` · Model Tier: `[Frontier / Fast]` |
| **🏭 Factory Observer Signal** | `[None / 1-line signal for /observe]` | Logged to `issues.md` / `feedback.md` if self-healing occurred |
```
