# 🏭 `shikamaru-factory` (Closed-Loop Software Factory v1.0) — Repository Instructions

**Purpose:** This repository is the **Master Software Factory** — a code-defined, closed-loop engineering system for orchestrating parallel AI coding agents, enforcing 0-token mechanical architecture guardrails, scoring agent runs via online evaluations, and continuously self-improving via an Observer workflow across Google Antigravity, Claude Code, Codex, Cursor, and OpenCode.

---

## 🗺️ Repository Map

| Directory / File | Purpose |
|------------------|---------|
| [`README.md`](README.md) | Overview of the Closed-Loop Software Factory architecture (Inner Loop + Outer Loop) |
| [`INVENTORY.md`](INVENTORY.md) | **Single Source of Truth** catalog of active stack packs, factory skills, mechanical linters, and golden templates |
| [`feedback.md`](feedback.md) | Closed-loop Observer signal log from real agent runs |
| [`core/rules/factory-protocol.md`](core/rules/factory-protocol.md) | Always-on Factory Guardrails: Inverse Trust Pyramid, Model-Tier Routing, Wave Isolation, 3-Strike Telemetry, Cross-Model Arbiter |
| [`core/skills/`](core/skills/) | 5 Factory Lifecycle Skills (`blueprint/`, `dispatch/`, `verify/`, `ship/`, `observe/`) |
| [`core/templates/`](core/templates/) | Root initialization templates (`CLAUDE.md.template`, `INDEX.md.template`, `issues.md.template`, `telemetry.md.template`) |
| [`stacks/nextjs-supabase/`](stacks/nextjs-supabase/) | Next.js 15+ · React 19 · TypeScript · Supabase · Vercel AI SDK stack pack (`v1.0`) |
| [`stacks/python-fastapi/`](stacks/python-fastapi/) | Python 3.12+ · `uv` · FastAPI · Pydantic v2 · Pytest stack pack (`v1.0`) |
| [`stacks/wp-hexagonal/`](stacks/wp-hexagonal/) | WordPress Hexagonal Modular Monolith (PSR-4, Ports & Adapters, Pure Domain, React/TS Admin) stack pack (`v1.0`) |
| [`scripts/`](scripts/) | Factory Deployment & Eval scripts (`sync-factory.ps1`, `sync-factory.sh`, `eval-factory.ps1`, `eval-factory.sh`) |

---

## 🚀 Common Tasks in This Repo

1. **Compile a Product Wave Matrix & EARS Specs (`/blueprint`):**
   Run `/blueprint` to generate `docs/planning/roadmap.md` (with `Wave`, `Depends On`, and non-overlapping `Touches` Isolation Zones) and `docs/specs/<NN-feature>/`.
2. **Deploy the Factory Engine into a Target Project:**
   - PowerShell: `.\scripts\sync-factory.ps1 -ProjectPath "..\my-project" -Stack "nextjs-supabase"`
   - Bash: `bash scripts/sync-factory.sh ../my-project nextjs-supabase`
3. **Run the Software Factory Eval Suite (`eval-factory`):**
   - PowerShell: `.\scripts\eval-factory.ps1`
   - Bash: `bash scripts/eval-factory.sh`
4. **Run the Closed-Loop Observer Agent (`/observe`):**
   Run `/observe <project-path>` to inspect `telemetry.md` and `issues.md`, extract new Mechanical Architecture Linter rules and `.template` files into `stacks/`, and verify 100% factory integrity with `eval-factory`.
