---
trigger: always_on
description: Closed-Loop Software Factory Execution Protocol — Inverse Trust Pyramid (0-Token Mechanical Architecture Linters), Parallel Wave Isolation, Swappable Model-Tier Routing, Online Run Telemetry Scorecard, and Observer Self-Improvement Loop
---

# 🏭 Rule: Closed-Loop Software Factory Protocol (`factory-protocol.md`)

**Purpose:** Deterministic, conflict-free, high-throughput execution across parallel AI coding agents (**Wave Swarms**) and swappable model tiers (**Frontier Models** vs. **Fast/Flash Models**)—backed by **Lauren Tan's Inverse Trust Pyramid** (0-token mechanical codebase constraints) and **Zach Lloyd's Closed-Loop Observer Architecture** (online run telemetry + automated factory self-improvement).

---

## 1. Factory-as-Code Architecture (`docs/` + `.agents/`)

To prevent Git merge collisions when 2–30+ parallel agents execute concurrently, the factory separates **System Foundation**, **Wave & Telemetry Matrix**, **Isolated Feature Specs**, and the **`.agents/` Factory Engine**:

1. **System Foundation (`docs/foundation/`):** Permanent architectural truths (`prd.md`, `architecture.md`, `tech-stack.md`, `decisions.md`).
2. **Wave & Telemetry Matrix (`docs/planning/`):**
   - `roadmap.md` — **Feature Specs Registry & Dependency Wave Matrix** (`Wave`, `Depends On`, and non-overlapping `Touches` Isolation Zones).
   - `telemetry.md` — **Online Run Telemetry Scorecard** tracking every feature run (`Attempts (1..3)`, `Strikes Used`, `Mechanical Linter Violations`, `Evidence Pass %`, `Model Tier Used`).
   - `issues.md` — Agent failure traces & strike root-cause log consumed by `/observe`.
3. **Isolated Feature Specs (`docs/specs/<NN-feature-slug>/`):**
   - `spec.md` — **Single Unified Feature Spec (`~80` lines):** Combines numbered **EARS Acceptance Criteria** (`Req 1.1..N`), Correctness Properties (`Property 1`, `Property 2`), Mermaid architecture flow, exact `[NEW]` / `[MODIFY]` files inside `Touches`, coupled `⚡ BATCH` implementation tasks, the UAT Evidence Table, and the Online Telemetry score in **1 zero-drift file**.
   - `evidence/*.png` — Real rendered browser proof screenshots captured by Playwright or `flash` Browser QA during `/verify`.
4. **Factory Engine (`.agents/`):**
   - `.agents/rules/` — Always-on guardrails (`factory-protocol.md` + `stack-rules.md`, strictly `<= 80` lines)
   - `.agents/skills/` — 5 Closed-Loop Factory Skills:
     - [`blueprint/SKILL.md`](../skills/blueprint/SKILL.md) (`/blueprint`) — Wave Matrix & EARS Specification Compiler
     - [`dispatch/SKILL.md`](../skills/dispatch/SKILL.md) (`/dispatch`) — Autonomous Wave Fleet Dispatcher & `00-scaffold` Mechanical Linter Installer
     - [`verify/SKILL.md`](../skills/verify/SKILL.md) (`/verify`) — Mechanical Linter Gate, Blind-Diff Arbiter, `flash` Browser QA & Online Eval Scorer
     - [`ship/SKILL.md`](../skills/ship/SKILL.md) (`/ship`) — Path-Scoped Per-Feature Commit & Evidence PR Pipeline
     - [`observe/SKILL.md`](../skills/observe/SKILL.md) (`/observe`) — Closed-Loop Observer Agent (Self-Improving Factory Workflow)

---

## 2. The Inverse Trust Pyramid ("The Codebase Does the Reviewing")

Never rely on lengthy natural-language prompts alone to keep parallel agents aligned. Enforce constraints across 3 inverted layers:

1. **Layer 1 (Base — 0-Token Mechanical Codebase Constraints):**
   - Installed automatically during `00-scaffold` (`src/shared/__tests__/architecture.test.ts`, `tests/test_architecture.py`, or `tests/Architecture/HexagonalArchitectureTest.php`).
   - Runs in `< 50ms` inside the native test runner (`vitest`, `pytest`, `phpunit`) on **every** task and mechanically blocks:
     - Cross-feature / sibling-module internal imports (`features/[a]` → `features/[b]`)
     - Server secret leaks (`SUPABASE_SERVICE_ROLE_KEY` without `import 'server-only'`) or infrastructure leaks into pure `Domain`/`Application`
     - Source files exceeding the **`300`-line Anti-Slop modularity cap**
     - Compiler/linter escape hatches (`@ts-ignore`, `@ts-expect-error`, `eslint-disable`, `: any`, `# type: ignore`, `# noqa`, `phpcs:ignore`, `@phpstan-ignore`)
     - Unfinished `TODO:`, `FIXME:`, or `HACK:` placeholder comments in shipped code
     - Test-tamper patterns (`.skip`, `.only`, `xit`, `@pytest.mark.skip` without issue ref, or empty/tautological test blocks) and unapproved manifest/lockfile drift (**Anti-Slopsquatting**)
2. **Layer 2 (Middle — Deterministic Invariant, Gate Immutability & Browser Proof):**
   - Mandatory **Red-First (`Red → Green`)** unit/invariant tests (`Property 1` happy path + `Property 2` invalid/unauthorized rejection), **Immutable Gate & Test-Tamper `git diff` Checks** (subagents may never edit `architecture.test.*`, linter configs, or weaken/delete existing tests), Golden-Path Playwright E2E specs (`e2e/*.spec.ts`), and real rendered browser screenshots (`docs/specs/<NN-feature-slug>/evidence/*.png`).
3. **Layer 3 (Top — Ultra-Lean Written Rules):**
   - `stack-rules.md` is strictly capped at `<= 80` lines so it never pollutes the agent context window.

---

## 3. Swappable Harness & Model-Tier Cost Routing

Treat models and agent harnesses as swappable variables:

| Model Tier | When to Route | Execution Rules |
| :--- | :--- | :--- |
| **A. Fast / Low-Cost Mode** *(Lightweight / Fast Tier — maps to `flash` subagent alias; default for Atomic Tasks & Browser QA)* | Isolated sub-tasks (`1.1`, `1.2`), Level 3 Browser QA walkthroughs (`evidence/*.png`), and deterministic test fixes. | **Strict Atomic Mode:** Execute **1 sub-task at a time**, scope context strictly to the feature's `Touches` Isolation Zone + `docs/specs/<NN-feature-slug>/`, copy from `.agents/skills/dispatch/examples/`, and run terminal verification after every step. |
| **B. Frontier Batch Mode** *(Top-Tier Reasoning — or harness-native Planner+Executor mode like Antigravity `Orchestrator` / Plan-Act)* | Coupled `⚡ BATCH` groups (schema + route handler + UI component), `/blueprint` wave architecture, and Blind-Diff Arbiter reviews. | **Coupled Batch Mode:** Declare `"Executing coupled batch: [task IDs]"`, implement coupled files together within the feature's `Touches` Isolation Zone, and run full verification (`build` + `typecheck` + `tests` + `architecture.test.*`). |

> **Version-Proof Routing:** Never hardcode expiring vendor model version names in rules, specs, or templates; route strictly by capability tier (`Frontier`, `Hybrid/Orchestrator`, `Fast`) and stable subagent aliases (`inherit`, `pro`, `flash`).

---

## 4. Parallel Wave Isolation, Budget Guard & 3-Strike Telemetry

### Multi-Agent Wave Isolation Rules
1. Two agents may execute **simultaneously** in the same Wave only when their `Depends On` prerequisites in `docs/planning/roadmap.md` are all `[x]` and their **`Touches (Isolation Zone)` paths do not overlap**.
2. Subagents must **only** modify files inside their assigned `docs/specs/<NN-feature-slug>/` and `Touches` paths—and must **never** edit `docs/planning/roadmap.md` or run `git add .` / `git commit` inside a subagent (the Wave Coordinator commits each verified feature atomically by path).

### The 3-Strike Rule, Online Telemetry & 2-Way Mobile Reply Bridge
If a compiler error, test failure, or mechanical linter violation persists after **3 fix attempts**:
1. **STOP** immediately — never attempt a 4th blind retry.
2. **LOG** the failure in `docs/planning/issues.md` and record `Strikes: 3 (BLOCKED)` in `docs/planning/telemetry.md`.
3. **2-WAY REMOTE ALERT & REPLY (`remote-notify.mjs`):**
   - If `TELEGRAM_BOT_TOKEN` + `TELEGRAM_CHAT_ID` (2-way Telegram Bot), an active GitHub PR (`gh` CLI), or `NOTIFY_WEBHOOK_URL` (Discord/Slack) is configured, run:
     ```bash
     node .agents/scripts/remote-notify.mjs --message "⚠️ 3-Strike Blocker on <feature>: <error>. Reply 'proceed', 'skip', or custom fix instructions." --wait-reply
     ```
   - When the human replies from Telegram or comments on the GitHub PR from their phone (`REMOTE_REPLY: <instruction>`), automatically resume execution using their instruction! Otherwise, wait for the human's reply in chat.

---

## 5. Closed-Loop Self-Healing & Cross-Model Review Arbiter

### 5.1 Automatic Closed-Loop Self-Healing (After Every Bug Fix or Strike)
Whenever an agent fixes a bug, resolves a review defect, or recovers from a strike, it **MUST execute this 3-step loop before ending its turn**:
1. **Step 1 — Executable Regression Test & Mechanical Linter Upgrade:** Add a unit test reproducing the bug, and if the mistake was structural, add a check to `architecture.test.ts` / `test_architecture.py` / `HexagonalArchitectureTest.php`.
2. **Step 2 — Online Telemetry & Issue Trace:** Update `docs/planning/telemetry.md` (recording attempt count & strike reason) and `docs/planning/issues.md`.
3. **Step 3 — Factory Observer Signal:** Emit a 1-line signal at the bottom of the response (`🏭 Factory Observer Signal: YYYY-MM-DD | [project] | [LINTER/TEMPLATE/RULE] | [signal]`) for `/observe` to harvest into `feedback.md`.

### 5.2 Evidence-Only Cross-Model Review Arbiter (Anti-Ping-Pong Gate)
When reviewing code or triaging external audit reports (`docs/audits/*.md`):
- Only report or act on provable **`[P0 — Blocker]`** (runtime crash, auth/RLS/security exploit, broken EARS requirement, or Mechanical Linter failure) and **`[P1 — Defect]`** (unhandled `design.md` Error Matrix case or race condition) with exact `file:line` and concrete trigger path.
- Suppress **`[P2 — Style/Nitpick]`** opinions and classify external audit items into **`✅ ALREADY FIXED`**, **`🛡️ REJECT (P2 / Guarded Upstream)`**, or **`🔴 OPEN P0/P1`** before touching code.
