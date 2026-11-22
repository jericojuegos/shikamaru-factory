---
name: blueprint
description: >-
  Compile product requirements or feature tickets into a conflict-free Dependency Wave
  Matrix (docs/planning/roadmap.md with non-overlapping Touches Isolation Zones) and
  deterministic EARS specification bundles in docs/specs/<NN-feature-slug>/
  (requirements.md, design.md, tasks.md, uat.md), or evaluate mid-flight blast radius.
  Use when initializing a project, adding features, or when the user invokes /blueprint.
---

# 📐 Skill: Wave Matrix & EARS Specification Compiler (`/blueprint`)

**Purpose:** Autonomous agent swarms fail when two agents edit overlapping files or work from vague requirements. `/blueprint` compiles high-level product goals into a **Dependency Wave Matrix** (`roadmap.md`) with strict **Isolation Zones (`Touches`)** and deterministic **EARS spec bundles** (`docs/specs/<NN-feature-slug>/`).

---

## Step 1 — Identify Blueprint Mode

- **Mode A (Full Project Wave Matrix + Starter Specs):** Initialize `docs/foundation/{prd,architecture,tech-stack,decisions}.md`, `docs/planning/{roadmap,telemetry,issues}.md`, `docs/specs/00-scaffold/`, and Wave 1–N feature spec bundles.
- **Mode B (Compile or Expand a Single Feature Spec):** Create or complete `docs/specs/<NN-feature-slug>/{requirements,design,tasks,uat}.md` using [`./resources/`](./resources/).
- **Mode C (Mid-Flight Blast-Radius Check):** Search the codebase for usages of any modified shared contract (`shared/types/`), DB column, or auth dependency, classify the blast radius (`🟢 ISOLATED`, `🟡 CONTAINED`, `🔴 CASCADING`, `⛔ BREAKING`), and re-sequence affected waves in `roadmap.md`.
- **Mode D (GitHub Issue Ingestion — `/blueprint #<issue-id>` or Issue URL):**
  - Fetch the GitHub issue directly via `gh issue view <issue-id> --json number,title,body,labels,comments`.
  - Compile the issue's problem statement and acceptance criteria into a deterministic EARS spec bundle at `docs/specs/<issue-id>-<slug>/{requirements,design,tasks,uat}.md`.
  - Assign a non-overlapping `Touches (Isolation Zone)` path and add the row to `docs/planning/roadmap.md` so `/dispatch <issue-id>-<slug>` can build, verify, and open a linked PR (`Closes #<issue-id>`) automatically.

---

## Step 2 — Enforce Non-Overlapping `Touches` Isolation Zones in `docs/planning/roadmap.md`

Every row in `docs/planning/roadmap.md` (**Feature Specs Registry & Dependency Wave Matrix**) MUST define:

| Feature ID | Title | Wave | Depends On | Touches (Strict Isolation Zone) | Model Tier | Status |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `00-scaffold` | Base App & Mechanical Linter | `Wave 0` | `None` | `src/shared/`, `src/lib/`, `.github/workflows/` | `Frontier` | `[ ]` |
| `01-<domain-a>` | Feature A | `Wave 1` | `00-scaffold` | `src/features/<domain-a>/`, `src/app/api/<domain-a>/` | `Frontier / Fast` | `[ ]` |
| `02-<domain-b>` | Feature B | `Wave 1` | `00-scaffold` | `src/features/<domain-b>/`, `src/app/api/<domain-b>/` | `Frontier / Fast` | `[ ]` |

> **Hard Factory Rule:** Two features placed in the **same `Wave`** MUST have **100% disjoint `Touches` directory paths** so parallel `/dispatch` subagents never trigger Git merge conflicts! If Feature B modifies a file inside Feature A's `Touches` zone, move Feature B to `Wave N+1` with `Depends On: 01-<domain-a>`.

---

## Step 3 — Compile the Feature Spec Bundle (`docs/specs/<NN-feature-slug>/`)

Using the templates in [`./resources/`](./resources/), generate:

1. **`requirements.md`** ([`./resources/requirements.md.template`](./resources/requirements.md.template)):
   - Assumptions (`A1`), Glossary, User Stories, and numbered **EARS Acceptance Criteria** (`Req 1.1 WHEN ..., THE System SHALL ...`, `Req 1.2 IF ..., THEN THE System SHALL ...`).
2. **`design.md`** ([`./resources/design.md.template`](./resources/design.md.template)):
   - Mermaid `flowchart TD` architecture diagram, exact `[NEW]` / `[MODIFY]` file table strictly inside the feature's `Touches` Isolation Zone, Data Models, Error Handling Matrix, and Correctness Invariants (`Property 1`, `Property 2`).
3. **`tasks.md`** ([`./resources/tasks.md.template`](./resources/tasks.md.template)):
   - Numbered tasks (`1.1`, `1.2`, `1.3`) with layer tags (`[BE]`, `[FE]`, `[E2E]`, `[REVIEW]`), coupled `⚡ BATCH` groups, mandatory Tier 1 unit tests (`1.3`), and atomic `[REVIEW]` checkpoint gates.
4. **`uat.md`** ([`./resources/uat.md.template`](./resources/uat.md.template)):
   - Level 1 (Mechanical Linter + Build + Unit/E2E Tests), Level 2 (EARS Functional Evidence Table), Level 3 (Autonomous Browser QA `evidence/*.png`), and the **Online Run Telemetry Scorecard** header.

---

## Step 4 — Output the Factory Blueprint Summary Card

```markdown
## 📐 Blueprint Compiled: `<NN-feature-slug or Project Wave Matrix>`

| Factory Dimension | Specification |
| :--- | :--- |
| **Wave & Dependencies** | `Wave [W] · Depends On: [list]` |
| **Touches (Isolation Zone)** | `[disjoint directory paths — 0 overlap with same-wave peers]` |
| **EARS Criteria & Properties** | `[X EARS Requirements · Property 1 (Happy) & Property 2 (Boundary Rejection)]` |
| **Execution Batches** | `[Y ⚡ BATCH waves · Recommended Model Tier: Frontier / Fast]` |
```
