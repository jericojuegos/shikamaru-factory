---
name: observe
description: >-
  Closed-Loop Software Factory Observer Agent (/observe): inspect completed agent runs,
  Online Run Telemetry (docs/planning/telemetry.md), strike logs (docs/planning/issues.md),
  and feedback.md signals to automatically upgrade the 0-Token Mechanical Architecture Linter,
  extract reusable code templates into stacks/<stack>/skills/dispatch/examples/, update
  stack-rules.md (<= 80 lines), and verify 100% factory integrity via eval-factory.
  Use after shipping a wave/project or when the user invokes /observe.
---

# 🔭 Skill: Closed-Loop Factory Observer Agent (`/observe`)

**Purpose:** Implement **Zach Lloyd's (Warp) Closed-Loop Self-Improving Software Factory** and **Lauren Tan's** rule that *"every repeated agent mistake must become a deterministic check."* Instead of fixing agent mistakes manually in chat and letting the next wave repeat them, `/observe` analyzes run telemetry and failure traces to upgrade the factory itself via code.

---

## Step 1 — Harvest Telemetry, Strike Traces & Observer Signals

Inspect the target project (if `<project-path>` is passed) and `shikamaru-factory`:
1. **`docs/planning/telemetry.md`:** Identify any feature run where `First-Pass Success == NO`, `Strikes Used > 0`, or `Mechanical Linter Violations > 0`.
2. **`docs/planning/issues.md` & `feedback.md`:** Read root causes of agent bugs, strike loops, or reviewer corrections.
3. **`docs/foundation/decisions.md`:** Identify battle-tested architectural patterns solved during the wave.

---

## Step 2 — Classify Candidates via the 3-Layer Inverse Trust Filter

Always prefer pushing learnings as **far down the Inverse Trust Pyramid as possible**:

1. **Priority 1 — `[UPGRADE — MECHANICAL LINTER]` (`architecture.test.ts.template`, `test_architecture.py.template`, `HexagonalArchitectureTest.php.template`):**
   - *Question:* Can this mistake or anti-pattern be caught in `< 50ms` by a 0-token regex/AST/filesystem assertion in the Mechanical Architecture Linter?
   - *Action:* Add a deterministic test case to the stack's Mechanical Architecture Linter template so **zero LLM tokens** are ever wasted on that mistake again!
2. **Priority 2 — `[EXTRACT — GOLDEN TEMPLATE]` (`stacks/<stack>/skills/dispatch/examples/*.template`):**
   - *Question:* Did the project build a verified, reusable plumbing pattern (e.g., webhook verifier, chunked state machine, RLS policy, AI eval harness) that future agents can copy?
   - *Action:* Strip project-specific names and extract a generalized `.template` file into `stacks/<stack>/skills/dispatch/examples/`.
3. **Priority 3 — `[REFINE — ULTRA-LEAN STACK RULE]` (`stacks/<stack>/rules/stack-rules.md`):**
   - *Question:* Is this a high-level framework rule that cannot be expressed in a mechanical linter or template?
   - *Hard Constraint:* `stacks/<stack>/rules/stack-rules.md` **MUST remain `<= 80` lines** (enforced by `eval-factory`). Merge concisely into existing bullets.

---

## Step 3 — Present the Closed-Loop Observer Upgrade Brief

Before modifying `shikamaru-factory` files (unless the user already said *"apply all"*), present:

```markdown
## 🔭 Closed-Loop Factory Observer Plan (`/observe`)
**Analyzed Source:** `[project-path / telemetry.md]` · **Stack Pack:** `[stack-name]`

### 1. 0-Token Mechanical Architecture Linter Upgrades (`[UPGRADE — MECHANICAL LINTER]`)
- **`[architecture.test.ts.template / etc.]`**: Add rule blocking `[anti-pattern]`
  - *Origin Telemetry / Strike Incident:* `[1-sentence root cause from telemetry.md / issues.md]`

### 2. Golden Code Templates to Extract (`[EXTRACT — GOLDEN TEMPLATE]`)
- **`[name.ext.template]`** → `stacks/[stack]/skills/dispatch/examples/`

### 3. Ultra-Lean Stack Rule Refinements (`<= 80` Lines)
- **`stacks/[stack]/rules/stack-rules.md`**: `[1-line update]`

---
Reply **"yes"** to apply these closed-loop upgrades, run `eval-factory`, and sync the hardened engine back to the target project!
```

---

## Step 4 — Apply Upgrades, Run `eval-factory` & Re-Sync Target Project

1. Apply the approved Mechanical Linter assertions, `.template` extractions, `INVENTORY.md` updates, and `feedback.md` archives.
2. **Mandatory Factory Eval Gate:**
   - Run `.\scripts\eval-factory.ps1` (Windows) or `bash scripts/eval-factory.sh` (macOS/Linux).
   - Confirm **`100% PASS (FACTORY EVAL RESULT: PASS)`**.
3. If `<project-path>` was provided, run `.\scripts\sync-factory.ps1 -ProjectPath "<project-path>"` so the project immediately inherits the hardened Mechanical Architecture Linter and templates.
