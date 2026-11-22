# 🏭 `shikamaru-factory` — Closed-Loop Autonomous Software Factory (`v1.0`)

> *"Engineer your coding agents like any other production system. Harden the inner loop with 0-token mechanical codebase constraints, orchestrate parallel wave fleets in the outer loop, measure every run with online evals, and close the self-improvement loop with an Observer agent."*
> — Inspired by **Zach Lloyd** (*Warp: Engineer Your Coding Agents Like Any Other System*) & **Lauren Tan** (*`pstack`: All Code Is Slop, Except Mine*)

---

## ⚡ Why `shikamaru-factory` Exists

Running a single coding agent interactively on a laptop—prompting it line-by-line, relying on "vibes," and manually QA-testing every change—does not scale. Conversely, launching an unconstrained multi-agent swarm without deterministic guardrails only automates technical debt ("AI Slop").

**`shikamaru-factory`** solves both by engineering the AI development lifecycle as a **Code-Defined, Closed-Loop Software Factory**:

1. **The Inner Loop (Lauren Tan's *Inverse Trust Pyramid*):**
   - **"The Codebase Does the Reviewing":** Instead of writing 2,000-line Markdown prompt files that LLMs drift from, `00-scaffold` installs a **0-Token Mechanical Architecture Linter** (`architecture.test.ts`, `test_architecture.py`, `HexagonalArchitectureTest.php`) that runs in `< 50ms` inside the native test runner and mechanically blocks cross-feature imports, missing `server-only`/`ABSPATH` guards, files `> 300` lines, `@ts-ignore`/`any` escape hatches, and unfinished `TODO:` placeholders.
   - **Mandatory Runtime & Visual Proof ("Test-Before-Notify"):** Agents are forbidden from declaring a feature done until automated unit/invariant tests, headless E2E tests, and real browser proof screenshots (`evidence/*.png`) pass.
2. **The Outer Loop (Zach Lloyd's *Closed-Loop Factory & Observer Architecture*):**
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
| **`/blueprint`** | **1. Wave Matrix & Spec Compiler** | Decomposes a PRD or GitHub Issue (`#<id>`) into a conflict-free **Dependency Wave Matrix** (`Wave`, `Depends On`, non-overlapping `Touches` Isolation Zones) and a single unified EARS spec file (`spec.md`). | `AGENTS.md`, `docs/foundation/*`, `docs/planning/roadmap.md`, `docs/specs/<NN-feature>/spec.md` |
| **`/dispatch`** | **2. Autonomous Wave Fleet Builder** | Executes `00-scaffold` (installing CI + the **0-Token Mechanical Architecture Linter**) and dispatches parallel fresh-context subagents wave-by-wave (`Wave 1 → Wave N`) without human babysitting. | Production code + unit/invariant tests + mechanical boundary tests |
| **`/verify`** | **3. Mechanical Audit & Online Eval Scorecard** | Runs the 0-token Mechanical Architecture Linter, Unit/E2E tests, autonomous `flash` Browser QA (`evidence/*.png`), Fresh-Context Blind Diff Arbiter, and computes the **Online Run Telemetry Scorecard**. | `docs/specs/<NN-feature>/evidence/*.png`, scored `uat.md`, `docs/planning/telemetry.md` |
| **`/ship`** | **4. Automated Commit & PR Pipeline** | Creates 1 atomic, path-scoped commit per verified feature, updates the Wave Matrix in `roadmap.md`, and generates an evidence-backed PR payload. | Clean feature branch commits + PR summary with telemetry scorecard |
| **`/observe`** | **5. Closed-Loop Observer Agent** | Inspects `docs/planning/{telemetry,issues}.md` and completed features to harvest new Mechanical Linter rules, golden `.template` files, and stack guardrails—verifying integrity with `eval-factory`. | Upgraded `architecture.test.*`, new `.template` examples, `EVAL RESULT: PASS` |

---

## 🗺️ Repository Structure

| Path | Purpose |
| :--- | :--- |
| [`INVENTORY.md`](INVENTORY.md) | **Single Source of Truth** catalog of active stack packs, factory skills, mechanical linters, and golden templates |
| [`core/rules/factory-protocol.md`](core/rules/factory-protocol.md) | Always-on Factory Guardrails: Inverse Trust Pyramid, Model-Tier Routing, Wave Isolation, 3-Strike Telemetry, Arbiter Gate |
| [`core/skills/blueprint/`](core/skills/blueprint/SKILL.md) | **`/blueprint`** — Wave Matrix & EARS Specification Compiler |
| [`core/skills/dispatch/`](core/skills/dispatch/SKILL.md) | **`/dispatch`** — Parallel Subagent Wave Orchestrator & `00-scaffold` Mechanical Linter Installer |
| [`core/skills/verify/`](core/skills/verify/SKILL.md) | **`/verify`** — Mechanical Linter Gate, Blind-Diff Arbiter, `flash` Browser QA & Online Eval Scorecard |
| [`core/skills/ship/`](core/skills/ship/SKILL.md) | **`/ship`** — Path-Scoped Per-Feature Commit & Evidence PR Pipeline |
| [`core/skills/observe/`](core/skills/observe/SKILL.md) | **`/observe`** — Closed-Loop Observer Agent (Self-Improving Factory Workflow) |
| [`stacks/nextjs-supabase/`](stacks/nextjs-supabase/) | Next.js 15+ · React 19 · TypeScript · Supabase · Vercel AI SDK stack pack (`v1.0`) |
| [`stacks/python-fastapi/`](stacks/python-fastapi/) | Python 3.12+ · `uv` · FastAPI · Pydantic v2 · Pytest stack pack (`v1.0`) |
| [`stacks/wp-hexagonal/`](stacks/wp-hexagonal/) | WordPress Hexagonal Modular Monolith (PSR-4, Ports & Adapters, Pure Domain, React/TS Admin) stack pack (`v1.0`) |
| [`scripts/sync-factory.ps1`](scripts/sync-factory.ps1) | Deploys the `.agents/` factory engine into any target repository (`scripts/sync-factory.sh` for Bash) |
| [`scripts/eval-factory.ps1`](scripts/eval-factory.ps1) | Automated 5-Suite Software Factory Integrity Eval (`scripts/eval-factory.sh` for Bash) |

---

## 🚀 Quick Start

### 1. Deploy the Factory Engine into a Target Repository
```powershell
# PowerShell (Windows)
.\scripts\sync-factory.ps1 -ProjectPath "..\my-autonomous-app" -Stack "nextjs-supabase"
```
```bash
# Bash (macOS / Linux)
bash scripts/sync-factory.sh ../my-autonomous-app nextjs-supabase
```

### 2. Run the Closed-Loop Factory Lifecycle
1. **`/blueprint`** — Compile your product requirements into an isolated Dependency Wave Matrix (`roadmap.md`) and EARS feature specs.
2. **`/dispatch Phase 1`** (or `/dispatch <NN-feature>`) — Launch the autonomous wave builder fleet.
3. **`/verify`** — Run the 0-token Mechanical Architecture Linter, browser proof capture (`evidence/*.png`), and Online Run Telemetry Scorecard.
4. **`/ship`** — Commit atomically per feature and package the evidence-backed PR.
5. **`/observe`** — Run the Observer Agent to harvest learnings back into mechanical linter rules and golden templates!

### 3. Run the Factory Eval Suite (`eval-factory`)
```powershell
.\scripts\eval-factory.ps1
```
