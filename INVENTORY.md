# 📦 `shikamaru-factory` — Master Factory Inventory (`v1.0`)

> **Single Source of Truth** catalog of all stack packs, factory protocol rules, closed-loop lifecycle skills, 0-token mechanical architecture linters, and golden code templates in `shikamaru-factory`.

---

## 1. Master Factory Stack Packs (`stacks/`)

| Name | Folder | Stack | Architecture Pattern | Status |
|------|--------|-------|----------------------|--------|
| `nextjs-supabase` | `stacks/nextjs-supabase/` | Next.js 15+ · React 19 · TypeScript · Supabase (`@supabase/ssr`) · Vercel AI SDK v4+ | Pragmatic Feature-Driven Architecture (`src/features/[domain]/`) | ✅ Active — v1.0 |
| `python-fastapi` | `stacks/python-fastapi/` | Python 3.12+ · `uv` · FastAPI · Pydantic v2 · SQLAlchemy / Supabase · Pytest | Modular Domain Architecture (`app/modules/[domain]/`) | ✅ Active — v1.0 |
| `wp-hexagonal` | `stacks/wp-hexagonal/` | PHP 8.2+ · Composer PSR-4 · WordPress · React/TypeScript (`@wordpress/scripts`) · PHPUnit / PHPStan | Feature-First Hexagonal Modular Monolith (`src/Modules/<Feature>/{Domain,Application,Infrastructure,Presentation}/`) | ✅ Active — v1.0 |

---

## 2. Factory Guardrail Rules (`core/rules/` & `stacks/*/rules/` → Synced to `.agents/rules/`)

| Component | Source Location | Project Location | Scope |
|-----------|-----------------|------------------|-------|
| **Factory Protocol** | `core/rules/factory-protocol.md` | `.agents/rules/factory-protocol.md` | Universal (Inverse Trust Pyramid, Model-Tier Cost Routing, Parallel Wave Isolation, 3-Strike Telemetry, Cross-Model Arbiter, Closed-Loop Self-Healing) |
| **Stack Rules** | `stacks/[stack]/rules/stack-rules.md` | `.agents/rules/stack-rules.md` | Stack-specific (`<= 80` lines: strict layer boundaries, security rules, deterministic pre-commit checklist) |

---

## 3. Closed-Loop Software Factory Skills (`core/skills/` → Synced to `.agents/skills/`)

| Slash Command | Skill Folder | Bundled Resources / Templates | Purpose |
|---------------|--------------|-------------------------------|---------|
| **`/blueprint`** | `core/skills/blueprint/SKILL.md` | `resources/spec.md.template` | **Wave Matrix & Unified EARS Spec Compiler:** Decomposes product goals or GitHub Issues (`#<id>`) into a conflict-free **Dependency Wave Matrix** (`roadmap.md` with non-overlapping `Touches` Isolation Zones) and 1 unified `docs/specs/<NN-feature>/spec.md` per feature |
| **`/dispatch`** | `core/skills/dispatch/SKILL.md` | `examples/*` *(injected per stack)* | **Autonomous Wave Fleet Dispatcher:** Executes `00-scaffold` (installing CI + the **0-Token Mechanical Architecture Linter**) and spawns fresh per-feature subagents wave-by-wave (`Wave 1 → Wave N`) in parallel without context bloat |
| **`/verify`** | `core/skills/verify/SKILL.md` | — | **Mechanical Audit & Online Eval Scorer:** Runs the 0-token Mechanical Architecture Linter, Unit/E2E tests, headless `flash` Browser QA (`evidence/*.png`), Fresh-Context Blind Diff Arbiter, and records the **Online Run Telemetry Scorecard** (`docs/planning/telemetry.md`) |
| **`/ship`** | `core/skills/ship/SKILL.md` | — | **Automated Commit & PR Pipeline:** Creates 1 path-scoped commit per verified feature, updates the Wave Matrix in `roadmap.md`, and generates an evidence-backed PR with embedded telemetry |
| **`/observe`** | `core/skills/observe/SKILL.md` | — | **Closed-Loop Observer Agent (Warp Architecture):** Harvests failure traces, strike logs (`issues.md`), and telemetry (`telemetry.md`) to upgrade the repo's **Mechanical Architecture Linter**, extract new `.template` files into `stacks/`, and verify with `eval-factory` |

---

## 4. 0-Token Mechanical Architecture Linters & Golden Templates (`stacks/*/skills/dispatch/examples/`)

| Stack | Template File | What It Enforces |
|-------|---------------|------------------|
| `core` (All Stacks) | `github-ci.yml.template` | Quota-friendly `.github/workflows/ci.yml` (`pull_request` + `push` on `main`/`master` with `cancel-in-progress: true`) |
| `nextjs-supabase` | `architecture.test.ts.template` | **0-Token Mechanical Architecture Linter** (`src/shared/__tests__/architecture.test.ts` — blocks cross-feature imports, `shared/ui` leaks, missing `server-only`, `> 300-line` God-files, `@ts-ignore`/`any`, and `TODO`/`FIXME` slop in `< 50ms`) |
| `nextjs-supabase` | `ai-eval.test.ts.template` | Vitest AI prompt & structured output eval suite (Tier 1 offline contract/injection checks + Tier 2 `RUN_AI_EVALS=1` golden dataset rubrics) |
| `nextjs-supabase` | `route-handler.ts.template` | Next.js 15+ Route Handler with `server-only`, `supabase.auth.getUser()`, and Zod `safeParse` |
| `nextjs-supabase` | `supabase-server.ts.template` | `@supabase/ssr` Server client (respects RLS) + Admin client (`import 'server-only'`) |
| `nextjs-supabase` | `rls-policies.sql.template` | User-scoped RLS policy, server-only table policy, signup trigger |
| `nextjs-supabase` | `feature.test.ts.template` | Vitest unit & invariant test skeleton (`src/features/[domain]/__tests__/`) |
| `python-fastapi` | `test_architecture.py.template` | **0-Token Mechanical Architecture Linter** (`tests/test_architecture.py` — blocks cross-module imports, SQL in `router.py`, `> 300-line` files, `# type: ignore`/`# noqa`, and `TODO` slop) |
| `python-fastapi` | `test_ai_eval.py.template` | Pytest AI prompt & Pydantic v2 structured output eval suite (`tests/evals/`) |
| `wp-hexagonal` | `HexagonalArchitectureTest.php.template` | **0-Token Mechanical Hexagonal Architecture Linter** (`tests/Architecture/HexagonalArchitectureTest.php` — enforces pure `Domain`/`Application` with zero `$wpdb`/WP globals, sibling module isolation, `<= 350-line` cap, and zero `phpcs:ignore` or `TODO` slop) |
| `wp-hexagonal` | `hexagonal-module.php.template` | Pure PHP `Domain` Entity/Port + `Application` Command/Handler + `$wpdb` `Infrastructure` Repository |
| `wp-hexagonal` | `hexagonal-rest-provider.php.template` | `Presentation/Rest/` controller with capability/nonce gate + `<Feature>ServiceProvider.php` |
| `wp-hexagonal` | `hexagonal-unit-test.php.template` | Zero-WP pure PHPUnit `Domain` & `Application` unit test skeleton (`tests/Unit/Modules/<Feature>/`) |
