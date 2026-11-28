---
name: intake
description: >-
  Ingest Day-2 Figma screenshots (docs/design-reference/ or docs/foundation/design-reference/),
  Figma URLs, client PRDs, or raw notes into a shikamaru-factory project. Auto-creates or
  updates docs/foundation/design-system.md and docs/planning/roadmap.md without writing code,
  then routes directly to /blueprint. Use when the user drops design references or invokes /intake.
---

# 🎨 Skill: Factory Design & Requirement Intake (`/intake`)

**Purpose:** Zero-friction Day-2 ingestion for **Closed-Loop Software Factory (`shikamaru-factory`)**. Drop Figma `.png`/`.jpg` exports into `docs/design-reference/` (or paste a Figma URL / client PRD / notes) and run **`/intake`** — no prompt memorization required.

---

## Step 1 — Scan Drop-Zones & Existing Factory Context

1. **Inspect Design & Doc Drop-Zones:**
   - Check `docs/design-reference/` and `docs/foundation/design-reference/` for `.png`, `.jpg`, `.jpeg`, `.webp`, `.pdf`, `.html`, or `.md` files.
   - Read every image directly with `read_file` (or inspect the Figma URL via the Figma plugin/MCP if provided).
   - **Host Chrome Isolation Rule:** When ingesting `.html` mockups in `docs/design-reference/`, ignore `[data-preview-only]` and `[data-host-chrome]` elements (e.g., `#wpadminbar`, `#adminmenu`, `#adminmenuwrap`, mockup switcher bars) and extract/implement ONLY `[data-build-scope="implement-only"]`.
   - Also incorporate any inline notes, PRDs, or GitHub issue details pasted alongside `/intake`.
2. **Read Existing Foundation:**
   - Read `AGENTS.md`, `docs/foundation/` (`prd.md`, `architecture.md`, `tech-stack.md`, `design-system.md` if present), and `docs/planning/roadmap.md`.

---

## Step 2 — Create or Update `docs/foundation/design-system.md`

Extract concrete visual specifications from the ingested designs and write (or merge into) `docs/foundation/design-system.md`:
1. **UI Layer & Shell:** Exact UI framework / design tokens used (e.g., Tailwind/shadcn, WordPress `--wpds-*` / `@tangible/ui` `--tui-*`, etc.).
2. **Color Palette, Typography & Spacing:** Exact hex/CSS variables, font scale, radii, borders, and layout density.
3. **Component & State Contracts:** Visible inputs, tables, buttons, modals, empty/loading/error patterns.
4. **Anti-Slop Guardrails:** Concise constraints that keep parallel `/dispatch` agents visually consistent.

---

## Step 3 — Brownfield Design-vs-Code Gap Audit & Sync `docs/planning/roadmap.md`

1. **Design-vs-Code Gap Audit (Automatic if source code already exists):**
   - Inspect existing routes, views, and modules in the repo and classify every screen/section in `docs/design-reference/` as **`✅ Already Implemented`** (keep `[x]`), **`🟡 Partial / Visual Delta`** (queue targeted delta), or **`❌ Missing`** (add `[ ]`).
2. **Update `docs/planning/roadmap.md`:**
   - Map **`🟡 Partial / Visual Delta`** and **`❌ Missing`** items into the **Dependency Wave Matrix** (`Feature ID`, `Title`, `Wave`, `Depends On`, non-overlapping `Touches`, `Model Tier`, `Status`) while preserving all existing `[x]` and `[>]` rows.
3. **Link Feature References (Non-Destructive):**
   - Link or copy feature-specific screenshots into `docs/specs/<NN-feature-slug>/design-reference/` without deleting originals in `docs/design-reference/`.

---

## Step 4 — Stop Before Coding & Output Intake Card

Do **not** write application code during `/intake`. End with this concise summary card:

```markdown
## 🎨 Intake Complete: [Project Name]
- **Inputs Ingested:** `[list files in docs/design-reference/ or Figma URL / PRD]`
- **Design System:** `docs/foundation/design-system.md` (`Created` | `Updated`)
- **Gap Audit:** `[A] ✅ Implemented · [B] 🟡 Partial/Delta · [C] ❌ Missing`
- **Wave Matrix Synced:** `[N] new/delta features in docs/planning/roadmap.md`

| Design Screen / Section | Codebase Status | Exact Gap / Delta | Roadmap Action |
| :--- | :--- | :--- | :--- |
| `[Screen Name]` | `✅ Implemented \| 🟡 Partial \| ❌ Missing` | `[Matched file or missing UI/logic]` | `[Keep [x] \| Delta [>] \| Add [ ]]` |

👉 **Next Command:** `/blueprint <NN-first-feature-slug>`
*(Reply `go` to compile the unified EARS spec from your Figma designs now.)*
```
