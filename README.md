# 🏭 `shikamaru-factory` — Closed-Loop Autonomous Software Factory (`v1.0`)

> **A code-defined, self-improving workflow for orchestrating parallel AI coding agents.**
> Replace fragile prompt rules with deterministic architecture tests, dispatch isolated subagents across dependency waves, score every run with telemetry, and continuously feed lessons back into your guardrails.

---

## ⚡ Why `shikamaru-factory` Exists

Running a single coding agent interactively on a laptop—prompting it line-by-line, relying on "vibes," and manually QA-testing every change—does not scale. Conversely, launching an unconstrained multi-agent swarm without deterministic guardrails only automates technical debt ("AI Slop").

**`shikamaru-factory`** solves both by engineering the AI development lifecycle as a **Code-Defined, Closed-Loop Software Factory**:

1. **The Inner Loop (*Inverse Trust Pyramid*):**
   - **"The Codebase Does the Reviewing":** Instead of writing 2,000-line Markdown prompt files that LLMs drift from, `00-scaffold` installs a **0-Token Mechanical Architecture Linter** (`architecture.test.ts`, `test_architecture.py`, `HexagonalArchitectureTest.php`) that runs in `< 50ms` inside the native test runner and mechanically blocks cross-feature imports, missing `server-only`/`ABSPATH` guards, files `> 300` lines, `@ts-ignore`/`any` escape hatches, and unfinished `TODO:` placeholders.
   - **Layer 2 Behavioral & Runtime Proof ("Test-Before-Notify"):** Enforces Red-First (`Red → Green`) unit/invariant tests, immutable gate & test-tamper `git diff` checks, anti-slopsquatting lockfile checks, multi-viewport DOM overlap + parallel `flash` critic QA, and real browser proof screenshots (`evidence/*.png`).
2. **The Outer Loop (*Closed-Loop Factory & Observer Architecture*):**
   - **Parallel Wave Fleet Dispatcher (`/dispatch`):** Decomposes work into a conflict-free **Dependency Wave Matrix** (`Wave 0 → Wave N`) with strict **Isolation Zones (`Touches`)**, spawning fresh per-feature subagents in parallel without context bloat.
   - **Swappable Harness & Model-Tier Cost Routing:** Works across Google Antigravity, Claude Code, Codex, Cursor, and OpenCode—routing coupled architecture batches to **Frontier Models** and atomic tasks / headless browser QA to **Fast/Flash Models**.
   - **Online Run Telemetry Scorecard (`/verify`):** Every feature run is scored quantitatively (`First-Pass Attempt Rate`, `Strikes Used (0..3)`, `Mechanical Linter Violations`, `Evidence Coverage %`).
   - **Closed-Loop Observer Agent (`/observe`):** Analyses run telemetry, strike logs (`issues.md`), and PR fixes to automatically extract new Mechanical Architecture Linter assertions, reusable `.template` files, and stack rules back into the factory.

---

## 🔄 The 5-Stage Software Factory Lifecycle

```mermaid
flowchart LR
    A["1. /blueprint\n(Wave Matrix & EARS Specs)"] --> B["2. /dispatch\n(Parallel Wave Fleet)"]
    B --> C["3. /verify\n(Mechanical Linter & Online Evals)"]
    C --> D["4. /ship\n(Path-Scoped PR Pipeline)"]
    D --> E["5. /observe\n(Closed-Loop Factory Observer)"]
    E -.->|"Upgrades Linter & Templates"| A
```

| Command | Factory Stage | What It Executes | Output Artifacts |
| :--- | :--- | :--- | :--- |
| **`/shika`** | **0. Project GPS & Brain Doctor** | Inspects repo/wave state, audits `.agents/` + `docs/` hygiene (with `-Clean` reset), and tells you the exact next command. | Compact `/shika` GPS card & next command |
| **`/blueprint`** | **1. Wave Matrix & Spec Compiler** | Decomposes a PRD or GitHub Issue (`#<id>`) into a conflict-free **Dependency Wave Matrix** (`Wave`, `Depends On`, non-overlapping `Touches` Isolation Zones) and a single unified EARS spec file (`spec.md`). | `AGENTS.md`, `docs/foundation/*`, `docs/planning/roadmap.md`, `docs/specs/<NN-feature>/spec.md` |
| **`/dispatch`** | **2. Autonomous Wave Fleet Builder** | Executes `00-scaffold` (installing CI + the **0-Token Mechanical Architecture Linter**) and dispatches parallel fresh-context subagents wave-by-wave (`Wave 1 → Wave N`) with Red-First tests and immutable gate checks. | Production code + unit/invariant tests + mechanical boundary tests |
| **`/verify`** | **3. Mechanical Audit & Online Eval Scorecard** | Runs the 0-token Mechanical Architecture Linter, Layer 2 test-tamper/anti-slopsquatting gates, multi-viewport DOM overlap + parallel `flash` Browser QA (`evidence/*.png`), Blind Diff Arbiter, and computes the **Online Run Telemetry Scorecard**. | `docs/specs/<NN-feature>/evidence/*.png`, scored `uat.md`, `docs/planning/telemetry.md` |
| **`/ship`** | **4. Automated Commit, PR & Walkthrough Pipeline** | Creates 1 atomic, path-scoped commit per verified feature, updates `roadmap.md`, generates an interactive **5-Layer Animated SVG Flow-Graph Wave/PR Walkthrough**, and packages an evidence-backed PR payload. | Clean feature branch commits, `docs/planning/walkthroughs/*.html` & PR summary |
| **`/observe`** | **5. Closed-Loop Observer Agent** | Inspects `docs/planning/{telemetry,issues}.md` and completed features to harvest new Mechanical Linter rules, golden `.template` files, and stack guardrails—verifying integrity with `eval-factory`. | Upgraded `architecture.test.*`, new `.template` examples, `EVAL RESULT: PASS` |

---

## 🗺️ Repository Structure

| Path | Purpose |
| :--- | :--- |
| [`.agents/rules/factory-protocol.md`](.agents/rules/factory-protocol.md) | Always-on Factory Guardrails: Inverse Trust Pyramid, Model-Tier Routing, Wave Isolation, 3-Strike Telemetry, Arbiter Gate |
| [`.agents/skills/shika/`](.agents/skills/shika/SKILL.md) | **`/shika`** — Project GPS, Step-by-Step Router & Brain Doctor Hygiene Audit |
| [`.agents/skills/blueprint/`](.agents/skills/blueprint/SKILL.md) | **`/blueprint`** — Universal Stack Auto-Discovery, `stack-rules.md` (`<= 80` lines) Tailoring, Wave Matrix & Unified `spec.md` Compiler |
| [`.agents/skills/dispatch/`](.agents/skills/dispatch/SKILL.md) | **`/dispatch`** — Dynamic `00-scaffold` 0-Token Mechanical Architecture Linter Generator & Parallel Subagent Wave Orchestrator |
| [`.agents/skills/verify/`](.agents/skills/verify/SKILL.md) | **`/verify`** — Mechanical Linter Gate, Multi-Viewport Overlap & Parallel `flash` Critic QA, Blind-Diff Arbiter & Online Eval Scorecard |
| [`.agents/skills/ship/`](.agents/skills/ship/SKILL.md) | **`/ship`** — Path-Scoped Per-Feature Commit, Evidence PR Pipeline & 5-Layer Animated SVG Flow-Graph Walkthrough |
| [`.agents/skills/observe/`](.agents/skills/observe/SKILL.md) | **`/observe`** — Closed-Loop Observer Agent (Self-Improving Factory Workflow) |
| [`.agents/scripts/`](.agents/scripts/) | Runtime Utilities (`office-dashboard.mjs` 2.5D Isometric AI Office & `remote-notify.mjs` 2-Way Mobile Reply Bridge) |
| [`.agents/templates/`](.agents/templates/) | Universal Stack-Agnostic Starter Templates (`AGENTS.md.template`, `stack-rules.md.template`, `telemetry.md.template`) |
| [`scripts/sync-factory.ps1`](scripts/sync-factory.ps1) | Deploys the universal `.agents/` factory engine into any target repository (supports `-Clean`; `scripts/sync-factory.sh` for Bash) |
| [`scripts/eval-factory.ps1`](scripts/eval-factory.ps1) | Automated Software Factory Integrity & Layer 4 Behavioral Gate / Subagent Handoff Trap Eval (`scripts/eval-factory.sh` for Bash) |

---

## 🚀 Quick Start

### 1. Deploy the Universal Factory Engine into Any Repository (Any Tech Stack)
```powershell
# PowerShell (Windows — add -Clean to reset drifting .agents/ files)
.\scripts\sync-factory.ps1 -ProjectPath "..\my-autonomous-app"
```
```bash
# Bash (macOS / Linux — add --clean as needed)
bash scripts/sync-factory.sh ../my-autonomous-app
```

### 2. Run the Closed-Loop Factory Lifecycle in Your AI Coding Agent (Antigravity, Claude Code, Codex, Cursor, OpenCode)
0. **`/shika`** — Check repo/wave status, audit `.agents/` + `docs/` hygiene, and get your exact next command.
1. **`/blueprint`** — Compile your product requirements into an isolated Dependency Wave Matrix (`roadmap.md`) and EARS feature specs.
2. **`/dispatch Phase 1`** (or `/dispatch <NN-feature>`) — Launch the autonomous wave builder fleet.
3. **`/verify`** — Run the 0-token Mechanical Architecture Linter, multi-viewport browser QA (`evidence/*.png`), and Online Run Telemetry Scorecard.
4. **`/ship`** — Commit atomically per feature, generate the animated SVG Wave/PR walkthrough, and package the evidence-backed PR.
5. **`/observe`** — Run the Observer Agent to harvest learnings back into mechanical linter rules and golden templates!

### 3. Launch the 0-Token 2.5D Isometric AI Office Dashboard (`http://localhost:4400`)
```bash
node .agents/scripts/office-dashboard.mjs
```

### 4. Run the Factory Eval Suite (`eval-factory`)
```powershell
.\scripts\eval-factory.ps1
```
