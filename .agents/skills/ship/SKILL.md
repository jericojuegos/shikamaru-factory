---
name: ship
description: >-
  Finalize a verified feature or completed wave: update docs/planning/roadmap.md ([>] -> [x]),
  sync docs/planning/telemetry.md, create 1 atomic path-scoped Git commit per verified feature,
  and output an evidence-backed Pull Request summary with the Online Run Telemetry Scorecard.
  Use after /verify passes or when the user invokes /ship.
---

# 🚢 Skill: Automated Path-Scoped Commit & PR Pipeline (`/ship`)

**Purpose:** Package verified agent work into clean, auditable, path-scoped Git commits and evidence-backed Pull Requests with zero cross-feature contamination.

---

## Step 1 — Pre-Ship Gate Check

1. Confirm `docs/specs/<NN-feature-slug>/spec.md` (Section 4) has `100%` of its EARS rows marked `[x]` with populated `Evidence / Proof` citations (and `docs/specs/<NN-feature-slug>/evidence/*.png` exists for any UI feature).
2. Confirm the **Online Run Telemetry Scorecard** row for `<NN-feature-slug>` has been appended to `docs/planning/telemetry.md`.

---

## Step 2 — Sync `docs/planning/roadmap.md` & `AGENTS.md`

1. Mark `<NN-feature-slug>` as complete (`[x]`) in `docs/planning/roadmap.md`.
2. Update `AGENTS.md` active stage/wave pointer if a full wave or phase just finished.

---

## Step 3 — Create Atomic, Path-Scoped Git Commit (Never `git add .` Across Unverified Files)

Stage **only** the feature's assigned `Touches` Isolation Zone paths, its `docs/specs/<NN-feature-slug>/` bundle, and the updated planning/telemetry files (respecting `.git/info/exclude` stealth exclusions if active):

```bash
git add <Touches-paths> docs/specs/<NN-feature-slug>/ docs/planning/roadmap.md docs/planning/telemetry.md
git commit -m "feat(<NN-feature-slug>): <concise summary> (Req 1.1-X.Y)"
```

---

## Step 3.5 — Interactive 5-Layer Wave / PR Architecture Walkthrough (`5+` Changed Files)

Whenever a shipped feature or completed Wave touches **`5+` source files** (making raw alphabetical GitHub diff review slow), generate a zero-dependency interactive **5-Layer Architecture & Stepped Diff Walkthrough** so the human reviewer can understand the full wave in 60 seconds:
1. Copy [`./resources/walkthrough.html.template`](./resources/walkthrough.html.template) → `docs/planning/walkthroughs/<wave-or-feature-slug>.html`.
2. Populate `WALKTHROUGH_DATA` by organizing changed files across **5 horizontal layers** (`1. Spec & Contracts` → `2. Data & Schema` → `3. Domain & API Engine` → `4. Interactive UI` → `5. Tests & Guardrails`) with key diff hunks and `3–6` stepped narration cards focused on **data transformations rather than line syntax**.
3. Present the walkthrough inline via `<agent-embed>` (in Antigravity) or link `docs/planning/walkthroughs/<wave-or-feature-slug>.html` in the PR description.

---

## Step 4 — Default Remote PR Creation (`gh pr create` / `glab mr create`) with Optional Local Review (`--local`)

Check `git remote get-url origin` and whether the user requested `--local` / `"review locally"`:

1. **DEFAULT — Remote Pull Request Flow (When `origin` Remote Exists & `--local` Not Passed):**
   - Push the verified feature branch to the remote repository:
     ```bash
     git push -u origin feat/<NN-feature-slug>
     ```
   - Open (or update) the Pull / Merge Request automatically with the full **Verification Evidence Table** and **Online Run Telemetry Scorecard** embedded in the PR body (including `Closes #<issue-id>` if ingested from an issue):
     - **GitHub (`gh` CLI):** `gh pr create --title "feat(<NN-feature-slug>): <Feature Title>" --body "<Evidence & Telemetry Markdown>"` *(automatically triggers GitHub Mobile / Web PR & CI notifications)*
     - **GitLab (`glab` CLI):** `glab mr create --title "feat(<NN-feature-slug>): <Feature Title>" --description "<Evidence & Telemetry Markdown>"`
     - **Fallback (If CLI not authenticated):** Output the direct clickable Compare/PR creation URL from the remote host.
2. **OPTIONAL — Instant Push Notification (`NOTIFY_WEBHOOK_URL` for Discord / Slack / Telegram):**
   - If `NOTIFY_WEBHOOK_URL` is defined in the environment or `.env`, send a non-blocking JSON webhook payload (`content` + `text` fields so it works on both Discord and Slack) with the PR link, feature title, `Strikes: 0/3`, and `Evidence: 100%`.
3. **OPTIONAL — Local Review & Merge Flow (When `--local` / `"review locally"` Is Requested, OR No `origin` Remote Exists):**
   - Keep the verified commit on local branch `feat/<NN-feature-slug>`.
   - Output the local testing URL (`http://localhost:...`), `git diff --stat main...feat/<NN-feature-slug>`, and `docs/specs/<NN-feature-slug>/evidence/*.png` paths, then ask:
     > *"Reply **'merge locally'** to run `git checkout main && git merge --no-ff feat/<NN-feature-slug>`, or connect a remote to open a PR!"*

```markdown
## 🚢 Shipped: `<NN-feature-slug>` — [Feature Title]

- **Review Mode:** `[🌐 Remote Pull Request (Default) — <PR URL> | 💻 Local Branch Review (--local)]`
- **Branch / Commit:** `feat/<NN-feature-slug>` (`<commit-hash>`) · **Closes:** `[#<issue-id> / N/A]`
- **Touches (Isolation Zone):** `<list of directories>`
- **Verification Proof:** [`docs/specs/<NN-feature-slug>/spec.md`](docs/specs/<NN-feature-slug>/spec.md) + `evidence/*.png`
- **Online Telemetry:** `Strikes: [0/3] · First-Pass: [YES/NO] · Mechanical Violations: 0 · Evidence: 100%`
- **Next Unblocked Wave in `roadmap.md`:** `[list next ready features or run /observe to harvest factory improvements]`
```
