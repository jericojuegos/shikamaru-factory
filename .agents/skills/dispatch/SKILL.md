---
name: dispatch
description: >-
  Execute Phase 0 (00-scaffold with 0-Token Mechanical Architecture Linter & GitHub Actions CI),
  build a single feature spec, OR autonomously orchestrate an entire multi-feature Wave/Phase
  (Wave 0 -> Wave N) by dispatching fresh parallel subagents per feature without context bloat.
  Use when building features, waves, or when the user invokes /dispatch.
---

# 🚀 Skill: Autonomous Wave Fleet Dispatcher (`/dispatch`)

**Purpose:** Scale from prompting 1 local agent to directing a parallel fleet of isolated worker agents. `/dispatch` supports:
- **Mode A — Single-Feature Dispatch (`/dispatch <NN-feature-slug>`):** Executes `00-scaffold` or a single feature inside the current session.
- **Mode B — Parallel Wave Fleet Orchestrator (`/dispatch Wave 1`, `/dispatch Phase 1`, or `/dispatch all`):** The Main Agent acts strictly as the **Wave Coordinator** (`< 10%` context usage) and dispatches **1 fresh subagent per feature** in parallel wave-by-wave!

---

## Step 1 — Wave 0 Gate (`00-scaffold`) & Dynamic 0-Token Mechanical Architecture Linter Generation

Before dispatching any `01+` feature wave, check `00-scaffold` in `docs/planning/roadmap.md`. If `00-scaffold` is not `[x]`, execute it first:

1. Read `docs/foundation/{architecture,tech-stack}.md` and `.agents/rules/stack-rules.md`, then scaffold the base application, test runner (`vitest`, `pytest`, `phpunit`, `go test`, `cargo test`, etc.), and a **Zero-Config Demo / Seed Fixture** (with graceful mock fallbacks when external third-party API keys are absent so CI, parallel subagents, and Browser QA can verify all flows deterministically).
2. **Dynamically Generate the Repo's 0-Token Mechanical Architecture Linter ("The Codebase Does the Reviewing"):**
   Write a fast (`< 50ms`), 0-dependency architecture test file directly inside the project's native test suite (e.g., `src/shared/__tests__/architecture.test.ts`, `tests/test_architecture.py`, `tests/Architecture/ArchitectureTest.php`, or `internal/arch_test.go`) that walks the source tree and **mechanically fails the test runner** if any agent violates `.agents/rules/stack-rules.md`:
   - **Rule 1 (Feature / Domain Isolation):** A feature module (`features/<domain-a>/` or `modules/<domain-a>/`) must NEVER import directly from a peer feature module (`<domain-b>`).
   - **Rule 2 (Layer & Secret Purity):** Stateless UI / presentation views must never execute raw SQL or import server-only secrets without explicit server guards (`import 'server-only'`, `ABSPATH`, etc.).
   - **Rule 3 (Anti-Slop Modularity Cap):** Production source files must stay `<= 300` lines.
   - **Rule 4 (Zero Compiler/Linter Escape Hatches):** Forbid `@ts-ignore`, `@ts-expect-error`, `eslint-disable`, explicit `: any`, `# type: ignore`, `# noqa`, `phpcs:ignore`, or `@phpstan-ignore`.
   - **Rule 5 (Zero Unfinished Slop Placeholders):** Forbid `TODO:`, `FIXME:`, or `HACK:` comments in shipped code.
   - **Rule 6 (Test Integrity — Zero Test Tampering):** Forbid `.skip`, `.only`, `xit`, `@pytest.mark.skip` (without an explicit issue ref), and empty/assertion-less test blocks across the test suite.
   - **Rule 7 (Anti-Slopsquatting & Lockfile Guard):** Fail if dependency manifests (`package.json`, `pyproject.toml`, `composer.json`) add unapproved packages not declared in `docs/foundation/tech-stack.md` / `spec.md`, or if the corresponding lockfile is missing/out of sync.
3. **Install Quota-Friendly GitHub Actions CI (`.github/workflows/ci.yml`):**
   If `.github/workflows/` does not exist yet (and stealth `.git/info/exclude` is not active), copy `.agents/skills/dispatch/examples/github-ci.yml.template` → `.github/workflows/ci.yml` tailored to the project's test runner.
4. Run full verification (`typecheck` + `test` + `build`), mark `00-scaffold` `[x]` in `roadmap.md`, and record Wave 0 telemetry in `docs/planning/telemetry.md`.

---

## Step 2 — Mode B: Parallel Wave Fleet Orchestration (`Wave 1 → Wave N`)

> **🔁 AUTONOMOUS WAVE LOOP:** When Mode B is triggered (`/dispatch Phase 1` or `/dispatch all`), **do not stop between tasks or between waves to ask for permission**. Execute `Wave 0 → Wave 1 → Wave 2 → Wave N` continuously until every requested feature in `docs/planning/roadmap.md` is `[x]` (stopping early only if a 3-Strike blocker occurs).

1. **Auto-Branch Guard:** If currently on `main`, `master`, or `develop`, automatically run `git checkout -b feat/wave-<N>` (or `feat/<NN-feature-slug>` in Mode A) so `main` is never dirtied mid-run.
2. **Select Unblocked Same-Wave Features:**
   - Read `docs/planning/roadmap.md` and select all features in the current `Wave` whose `Depends On` prerequisites are `[x]`.
   - Verify their `Touches (Isolation Zone)` paths are disjoint, and mark their rows `[>]` in `roadmap.md`.
3. **Spawn Parallel Per-Feature Subagents (`invoke_subagent` / `task` tool) with Worktree / Isolation-Zone Safety:**
   - **Choose the Isolation Strategy Based on Wave Topology:**
     - **Strategy 1 — Disjoint `Touches` Isolation Zones (Default Fast Path in Shared Workspace):** When same-wave features have 100% non-overlapping `Touches` directories, spawn subagents with `Workspace: "inherit"` (Antigravity) or standard parallel `task` tool calls (Claude Code / Codex / OpenCode), and run `pnpm build` / `pnpm test:e2e` once at the Inter-Wave Root Checkpoint.
     - **Strategy 2 — Physical Git Worktree Isolation (`--worktree` or `Workspace: "share"`):** When parallel agents need to switch branches independently, run concurrent full builds/migrations, or touch overlapping config files:
       - **In Google Antigravity:** Pass **`Workspace: "share"`** to `invoke_subagent` (creates a native shared-repository worktree per subagent).
       - **In Claude Code / CLI Harnesses:** Use **`isolation: worktree`** (or `git worktree add ../wt-<NN-feature-slug> -b feat/<NN-feature-slug>`) so each subagent builds and tests in its own isolated working tree on disk before the Wave Coordinator merges the verified branch.
   - For each feature in the active Wave, spawn a fresh worker subagent with this exact scoped contract:
     ```text
     Execute feature `<NN-feature-slug>` autonomously end-to-end:
     1. Read `AGENTS.md`, `docs/foundation/`, and `docs/specs/<NN-feature-slug>/spec.md`.
     2. If `spec.md` is missing, run `.agents/skills/blueprint/SKILL.md` (Mode B) first.
     3. Implement all tasks and unit/invariant tests in `docs/specs/<NN-feature-slug>/spec.md` (Section 3) using `.agents/skills/dispatch/examples/`.
     4. Run `.agents/skills/verify/SKILL.md` (including the 0-token Mechanical Architecture Linter and Online Run Telemetry scoring) and update `docs/specs/<NN-feature-slug>/spec.md` (Section 4).
     5. STRICT WAVE ISOLATION & GATE IMMUTABILITY RULE: Only create or modify files inside `docs/specs/<NN-feature-slug>/` and your assigned `Touches` zone (`<Touches>`). Write `Property 1` / `Property 2` tests Red-First (`Red → Green`), and do NOT edit `docs/planning/roadmap.md`, `architecture.test.*`, linter/hook configs, or weaken/delete existing tests. Do NOT run `git add` or `git commit` inside a subagent.
     ```
4. **Inter-Wave Root Checkpoint, Telemetry Sync & Path-Scoped Commits:**
   - When the Wave's subagents complete, the Wave Coordinator runs root verification once:
     - `pnpm tsc --noEmit && pnpm test --run && pnpm build` (or `uv run ruff check . && uv run pytest` / `vendor/bin/phpunit`).
     - If `e2e/*.spec.ts` exists, run `pnpm test:e2e` (`npx playwright test`) once at the Wave boundary.
     - Run autonomous `flash` Browser QA across any UI routes touched in the Wave to capture `docs/specs/<NN-feature-slug>/evidence/*.png`.
   - Run **`/ship`** (`../ship/SKILL.md`) to append each feature's run score to `docs/planning/telemetry.md`, mark the Wave's features `[x]` in `docs/planning/roadmap.md`, and create **1 separate, path-scoped commit per verified feature**:
     ```bash
     git add <Touches-for-feature-A> docs/specs/<NN-feature-A>/
     git commit -m "feat(<NN-feature-A>): <summary> (Req 1.1-X.Y)"
     ```
   - Immediately dispatch the next Wave (`Wave N+1`) until all target waves are `[x]`!

---

## Step 3 — Mode A: Single-Feature Task Execution Loop

When executing a single feature in Mode A:
1. Mark active task or `⚡ BATCH` group `[>]` in `docs/specs/<NN-feature-slug>/tasks.md`.
2. Adapt golden templates from [`.agents/skills/dispatch/examples/`](./examples/) and write unit/invariant tests (`Property 1` & `Property 2`) **Red-First (`Red → Green`)**: run the new tests once before implementation to confirm they fail (`Red`), then implement the feature code to turn them `Green`.
3. Run terminal verification + the **0-Token Mechanical Architecture Linter** after every batch (respecting the **3-Strike Rule** in `.agents/rules/factory-protocol.md`).
4. Create atomic checkpoint commits at `[REVIEW]` tasks, then automatically run **`/verify`** (`../verify/SKILL.md`) and **`/ship`** (`../ship/SKILL.md`).
