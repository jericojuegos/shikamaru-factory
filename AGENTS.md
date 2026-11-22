# 🏭 `shikamaru-factory` (Closed-Loop Software Factory v1.0) — Repository Instructions

**Purpose:** This repository is the **Master Software Factory** — a code-defined, closed-loop engineering system for orchestrating parallel AI coding agents, enforcing 0-token mechanical architecture guardrails, scoring agent runs via online evaluations, and continuously self-improving via an Observer workflow across Google Antigravity, Claude Code, Codex, Cursor, and OpenCode.

---

## 🗺️ Repository Map

| Directory / File | Purpose |
|------------------|---------|
| [`README.md`](README.md) | Overview of the Universal Closed-Loop Software Factory architecture (Inner Loop + Outer Loop) |
| [`feedback.md`](feedback.md) | Closed-loop Observer signal log from real agent runs |
| [`.agents/rules/factory-protocol.md`](.agents/rules/factory-protocol.md) | Always-on Factory Guardrails: Inverse Trust Pyramid, Model-Tier Routing, Wave Isolation, 3-Strike Telemetry, Cross-Model Arbiter |
| [`.agents/skills/`](.agents/skills/) | 5 Universal Factory Lifecycle Skills (`blueprint/`, `dispatch/`, `verify/`, `ship/`, `observe/`) |
| [`.agents/templates/`](.agents/templates/) | Universal Stack-Agnostic Templates (`AGENTS.md.template`, `stack-rules.md.template`, `CLAUDE.md.template`, `INDEX.md.template`, `issues.md.template`, `telemetry.md.template`) |
| [`scripts/`](scripts/) | Factory Deployment & Eval scripts (`sync-factory.ps1`, `sync-factory.sh`, `eval-factory.ps1`, `eval-factory.sh`) |

---

## 🚀 Common Tasks in This Repo

1. **Compile a Product Wave Matrix, `stack-rules.md` & Unified `spec.md` (`/blueprint`):**
   Run `/blueprint` to auto-discover/select any tech stack, generate `.agents/rules/stack-rules.md` (`<= 80` lines), and compile `docs/planning/roadmap.md` + `docs/specs/<NN-feature>/spec.md`.
2. **Deploy the Universal Factory Engine into Any Target Project:**
   - PowerShell: `.\scripts\sync-factory.ps1 -ProjectPath "..\my-project"`
   - Bash: `bash scripts/sync-factory.sh ../my-project`
3. **Run the Software Factory Eval Suite (`eval-factory`):**
   - PowerShell: `.\scripts\eval-factory.ps1`
   - Bash: `bash scripts/eval-factory.sh`
4. **Run the Closed-Loop Observer Agent (`/observe`):**
   Run `/observe <project-path>` to inspect `telemetry.md` and `issues.md`, upgrade the project's 0-Token Mechanical Architecture Linter and `.template` examples, and verify 100% factory integrity with `eval-factory`.
