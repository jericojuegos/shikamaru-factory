---
name: blueprint
description: >-
  Compile product requirements, feature tickets, or GitHub Issues (#id) into a conflict-free
  Dependency Wave Matrix (docs/planning/roadmap.md with non-overlapping Touches Isolation Zones)
  and a single unified EARS specification file in docs/specs/<NN-feature-slug>/spec.md, or
  evaluate mid-flight blast radius. Use when initializing a project, adding features, or when
  the user invokes /blueprint.
---

# 📐 Skill: Wave Matrix & Unified EARS Spec Compiler (`/blueprint`)

**Purpose:** Autonomous agent swarms fail when two agents edit overlapping files or read 4 fragmented spec files that drift out of sync. `/blueprint` compiles product goals into a **Dependency Wave Matrix** (`roadmap.md`) with strict **Isolation Zones (`Touches`)** and **1 unified, zero-drift `docs/specs/<NN-feature-slug>/spec.md` file** per feature.

---

## Step 1 — Identify Blueprint Mode

- **Mode A (Full Project Wave Matrix + Starter Specs):** Initialize `docs/foundation/{prd,architecture,tech-stack,decisions}.md`, `docs/planning/{roadmap,telemetry,issues}.md`, `docs/specs/00-scaffold/spec.md`, and Wave 1–N feature `spec.md` files.
- **Mode B (Compile or Expand a Single Feature Spec):** Create or update `docs/specs/<NN-feature-slug>/spec.md` using [`./resources/spec.md.template`](./resources/spec.md.template).
- **Mode C (Mid-Flight Blast-Radius Check):** Search the codebase for usages of any modified shared contract (`shared/types/`), DB column, or auth dependency, classify the blast radius (`🟢 ISOLATED`, `🟡 CONTAINED`, `🔴 CASCADING`, `⛔ BREAKING`), and re-sequence affected waves in `roadmap.md`.
- **Mode D (GitHub Issue Ingestion — `/blueprint #<issue-id>` or Issue URL):**
  - Fetch the GitHub issue directly via `gh issue view <issue-id> --json number,title,body,labels,comments`.
  - Compile the issue's problem statement and acceptance criteria into a single unified spec at `docs/specs/<issue-id>-<slug>/spec.md`.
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

## Step 3 — Compile the Single Unified Feature Spec (`docs/specs/<NN-feature-slug>/spec.md`)

Using [`./resources/spec.md.template`](./resources/spec.md.template), generate **one** cohesive `docs/specs/<NN-feature-slug>/spec.md` (`~80–120` lines) containing all 4 sections:
1. **Section 1 — EARS Requirements & Invariants:** Assumptions (`A1`), Non-Goals, numbered EARS criteria (`Req 1.1..N`), and unit-test invariants (`Property 1` happy path, `Property 2` boundary rejection).
2. **Section 2 — Technical Design & File Placement:** Mermaid `flowchart TD` data flow and exact `[NEW]` / `[MODIFY]` file table strictly inside the feature's `Touches` Isolation Zone.
3. **Section 3 — Implementation Batches (`/dispatch`):** Coupled `⚡ BATCH` task groups with mandatory Tier 1 unit tests (`1.3`) and `[REVIEW]` Mechanical Linter checkpoints.
4. **Section 4 — Verification Evidence & Online Run Telemetry (`/verify`):** UAT Evidence table (`test:line` + `./evidence/*.png`) and the Online Telemetry line.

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
