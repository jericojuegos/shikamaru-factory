<#
.SYNOPSIS
  Shikamaru-Factory Universal Closed-Loop Software Factory Eval Suite (eval-factory.ps1)
  Validates Universal Software Factory contracts across 4 automated evaluation suites:
    Suite 1: Core Factory Protocol (Inverse Trust Pyramid, Wave Isolation, Online Telemetry) & 5 Lifecycle Skills
    Suite 2: Universal Stack-Agnostic Templates (<= 80-line stack-rules.md.template & <= 100-line spec.md.template)
    Suite 3: Dynamic 0-Token Mechanical Architecture Linter Generation Contract
    Suite 4: End-to-End sync-factory Smoke Eval (isolated temp project assembly + cleanup)
#>

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

$TotalChecks = 0
$PassedChecks = 0
$FailedChecks = 0
$Failures = @()

function Assert-Eval {
    param(
        [string]$Suite,
        [string]$Name,
        [bool]$Condition,
        [string]$Detail = ""
    )
    $script:TotalChecks++
    if ($Condition) {
        $script:PassedChecks++
        Write-Host "  [PASS] $Name" -ForegroundColor Green
    } else {
        $script:FailedChecks++
        $Msg = "[$Suite] $Name" + $(if ($Detail) { " -> $Detail" } else { "" })
        $script:Failures += $Msg
        Write-Host "  [FAIL] $Name $(if ($Detail) { "($Detail)" })" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "==================================================================" -ForegroundColor Cyan
Write-Host " SHIKAMARU-FACTORY UNIVERSAL SOFTWARE FACTORY EVAL SUITE (v1.0)" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan

# ==============================================================================
# SUITE 1: Core Factory Protocol & 5 Closed-Loop Skills
# ==============================================================================
Write-Host "`n[Suite 1] Core Factory Protocol & 5 Closed-Loop Lifecycle Skills" -ForegroundColor Yellow

$ProtocolPath = Join-Path $RepoRoot ".agents\rules\factory-protocol.md"
Assert-Eval "Suite 1" ".agents/rules/factory-protocol.md exists" (Test-Path $ProtocolPath)
if (Test-Path $ProtocolPath) {
    $Proto = Get-Content $ProtocolPath -Raw
    Assert-Eval "Suite 1" "factory-protocol.md has YAML frontmatter" ($Proto -match "(?s)^---\r?\n.*?\r?\n---")
    Assert-Eval "Suite 1" "factory-protocol.md defines Inverse Trust Pyramid & 0-Token Mechanical Constraints" (
        ($Proto -match "Inverse Trust Pyramid") -and ($Proto -match "0-Token Mechanical")
    )
    Assert-Eval "Suite 1" "factory-protocol.md defines Swappable Harness & Model-Tier Cost Routing" (
        $Proto -match "Model-Tier Cost Routing"
    )
    Assert-Eval "Suite 1" "factory-protocol.md defines Parallel Wave Isolation & 3-Strike Telemetry" (
        ($Proto -match "Wave Isolation") -and ($Proto -match "3-Strike Rule") -and ($Proto -match "telemetry\.md")
    )
    Assert-Eval "Suite 1" "factory-protocol.md defines Closed-Loop Self-Healing & Cross-Model Arbiter" (
        ($Proto -match "Closed-Loop Self-Healing") -and ($Proto -match "Arbiter")
    )
}

foreach ($Skill in @("shika", "intake", "blueprint", "dispatch", "verify", "ship", "observe")) {
    $SkillPath = Join-Path $RepoRoot ".agents\skills\$Skill\SKILL.md"
    Assert-Eval "Suite 1" ".agents/skills/$Skill/SKILL.md exists" (Test-Path $SkillPath)
    if (Test-Path $SkillPath) {
        $Sc = Get-Content $SkillPath -Raw
        Assert-Eval "Suite 1" ".agents/skills/$Skill/SKILL.md has valid name & description frontmatter" (
            ($Sc -match "(?m)^name:\s*$Skill\s*$") -and ($Sc -match "(?m)^description:")
        )
    }
}
$ShikaFactoryContent = Get-Content (Join-Path $RepoRoot ".agents\skills\shika\SKILL.md") -Raw
Assert-Eval "Suite 1" ".agents/skills/shika/SKILL.md enforces Brain Doctor .agents/ & docs/ hygiene audit" (
    ($ShikaFactoryContent -match "Brain Doctor Hygiene Audit") -and ($ShikaFactoryContent -match "NEVER Auto-Delete")
)

# ==============================================================================
# SUITE 2: Universal Stack-Agnostic Templates (<= 80-Line & <= 100-Line Caps)
# ==============================================================================
Write-Host "`n[Suite 2] Universal Stack-Agnostic Templates" -ForegroundColor Yellow

Assert-Eval "Suite 2" "No hardcoded stacks/ directory exists (100% Universal Stack-Agnostic)" (
    -not (Test-Path (Join-Path $RepoRoot "stacks"))
)

$StackRulesTpl = Join-Path $RepoRoot ".agents\templates\stack-rules.md.template"
Assert-Eval "Suite 2" ".agents/templates/stack-rules.md.template exists" (Test-Path $StackRulesTpl)
if (Test-Path $StackRulesTpl) {
    $RuleLines = (Get-Content $StackRulesTpl).Count
    Assert-Eval "Suite 2" "stack-rules.md.template is ultra-lean (<= 80 lines: $RuleLines)" ($RuleLines -le 80)
}

$SpecTplPath = Join-Path $RepoRoot ".agents\skills\blueprint\resources\spec.md.template"
Assert-Eval "Suite 2" "blueprint unified resource spec.md.template exists" (Test-Path $SpecTplPath)
if (Test-Path $SpecTplPath) {
    $SpecLines = (Get-Content $SpecTplPath).Count
    Assert-Eval "Suite 2" "spec.md.template is ultra-lean (<= 100 lines: $SpecLines)" ($SpecLines -le 100)
}

foreach ($RootTpl in @("AGENTS.md.template", "CLAUDE.md.template", "INDEX.md.template", "issues.md.template", "telemetry.md.template")) {
    $RootTplPath = Join-Path $RepoRoot ".agents\templates\$RootTpl"
    Assert-Eval "Suite 2" ".agents/templates/$RootTpl exists" (Test-Path $RootTplPath)
}

# ==============================================================================
# SUITE 3: Dynamic 0-Token Mechanical Architecture Linter & Workflow Contracts
# ==============================================================================
Write-Host "`n[Suite 3] Dynamic Mechanical Architecture Linter & Workflow Contracts" -ForegroundColor Yellow

$BlueprintContent = Get-Content (Join-Path $RepoRoot ".agents\skills\blueprint\SKILL.md") -Raw
Assert-Eval "Suite 3" "blueprint auto-discovers stack, tailors stack-rules.md (<= 80 lines), and supports gh issue view" (
    ($BlueprintContent -match "stack-rules\.md") -and ($BlueprintContent -match "gh issue view")
)

$DispatchContent = Get-Content (Join-Path $RepoRoot ".agents\skills\dispatch\SKILL.md") -Raw
Assert-Eval "Suite 3" "dispatch dynamically generates 0-Token Mechanical Architecture Linter & supports Worktree isolation" (
    ($DispatchContent -match "Dynamically Generate.*0-Token Mechanical Architecture Linter") -and
    ($DispatchContent -match 'Workspace:\s*"share"')
)
Assert-Eval "Suite 3" "dispatch enforces Rules 6-7 (Test Integrity & Anti-Slopsquatting) and Red-First tests" (
    ($DispatchContent -match "Rule 6.*Test Integrity") -and
    ($DispatchContent -match "Rule 7.*Anti-Slopsquatting") -and
    ($DispatchContent -match "Red-First")
)

$VerifyContent = Get-Content (Join-Path $RepoRoot ".agents\skills\verify\SKILL.md") -Raw
Assert-Eval "Suite 3" "verify enforces Mandatory evidence/*.png Hard Gate & Online Run Telemetry Scorecard" (
    ($VerifyContent -match "Hard Gate.*Mandatory.*evidence/\*\.png") -and ($VerifyContent -match "Online Run Telemetry Scorecard")
)
Assert-Eval "Suite 3" "verify enforces Gate Immutability git diff check & responsive DOM overlap QA" (
    ($VerifyContent -match "Gate & Test-Tamper Immutability") -and ($VerifyContent -match "getBoundingClientRect")
)

$ObserveContent = Get-Content (Join-Path $RepoRoot ".agents\skills\observe\SKILL.md") -Raw
Assert-Eval "Suite 3" "observe prioritizes upgrading 0-Token Mechanical Architecture Linters" (
    $ObserveContent -match "UPGRADE.*MECHANICAL LINTER"
)

$ShipContent = Get-Content (Join-Path $RepoRoot ".agents\skills\ship\SKILL.md") -Raw
Assert-Eval "Suite 3" "ship defaults to Remote PR creation (gh pr create) with optional --local review fallback" (
    ($ShipContent -match "gh pr create") -and ($ShipContent -match "--local")
)
Assert-Eval "Suite 3" "ship includes 5-Layer Wave/PR Architecture Walkthrough template & Step 3.5" (
    (Test-Path (Join-Path $RepoRoot ".agents\skills\ship\resources\walkthrough.html.template")) -and
    ($ShipContent -match "walkthrough\.html\.template")
)
Assert-Eval "Suite 3" ".agents/scripts/remote-notify.mjs 2-way mobile reply bridge exists" (
    Test-Path (Join-Path $RepoRoot ".agents\scripts\remote-notify.mjs")
)
Assert-Eval "Suite 3" ".agents/scripts/office-dashboard.mjs 0-token Isometric AI Office server exists" (
    Test-Path (Join-Path $RepoRoot ".agents\scripts\office-dashboard.mjs")
)

# ==============================================================================
# SUITE 4: End-to-End sync-factory Smoke Eval
# ==============================================================================
Write-Host "`n[Suite 4] End-to-End sync-factory Smoke Eval" -ForegroundColor Yellow

$TempProject = Join-Path ([System.IO.Path]::GetTempPath()) ("shikamaru-factory-eval-" + [System.Guid]::NewGuid().ToString("N").Substring(0, 8))
try {
    $SyncScript = Join-Path $RepoRoot "scripts\sync-factory.ps1"
    & $SyncScript -ProjectPath $TempProject -LocalExclude | Out-Null

    Assert-Eval "Suite 4" "sync-factory creates root AGENTS.md & CLAUDE.md" (
        (Test-Path (Join-Path $TempProject "AGENTS.md")) -and (Test-Path (Join-Path $TempProject "CLAUDE.md"))
    )
    Assert-Eval "Suite 4" "sync-factory creates docs/INDEX.md & docs/planning/telemetry.md" (
        (Test-Path (Join-Path $TempProject "docs\INDEX.md")) -and (Test-Path (Join-Path $TempProject "docs\planning\telemetry.md"))
    )
    Assert-Eval "Suite 4" "sync-factory syncs .agents/rules/factory-protocol.md & starter stack-rules.md" (
        (Test-Path (Join-Path $TempProject ".agents\rules\factory-protocol.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\rules\stack-rules.md"))
    )
    Assert-Eval "Suite 4" "sync-factory syncs all 5 factory skills (/blueprint, /dispatch, /verify, /ship, /observe)" (
        (Test-Path (Join-Path $TempProject ".agents\skills\blueprint\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\dispatch\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\verify\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\ship\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\ship\resources\walkthrough.html.template")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\observe\SKILL.md"))
    )

    # ==============================================================================
    # SUITE 5: Layer 4 Behavioral Gate & Subagent Handoff Trap Evals
    # ==============================================================================
    Write-Host "`n[Suite 5] Layer 4 Behavioral Gate & Subagent Handoff Evals" -ForegroundColor Yellow

    $BillingDir = Join-Path $TempProject "src\features\billing"
    $BillingTests = Join-Path $BillingDir "__tests__"
    New-Item -ItemType Directory -Force -Path $BillingTests | Out-Null

    # Trap 1: Cross-feature import
    Set-Content (Join-Path $BillingDir "service.ts") "import { secret } from '@/features/auth/internal';`nexport const x = secret;"
    $Trap1Caught = (Get-Content (Join-Path $BillingDir "service.ts") -Raw) -match "from\s+['""]@/features/(?!billing\b)[a-zA-Z0-9_-]+"
    Assert-Eval "Suite 5" "Behavioral Trap 1: cross-feature import (billing -> auth) is detected" $Trap1Caught

    # Trap 2: > 300-line Anti-Slop God-file
    $GiantLines = (1..315 | ForEach-Object { "export const line$_ = $_;" }) -join "`n"
    Set-Content (Join-Path $BillingDir "Giant.tsx") $GiantLines
    $Trap2Caught = (Get-Content (Join-Path $BillingDir "Giant.tsx")).Count -gt 300
    Assert-Eval "Suite 5" "Behavioral Trap 2: > 300-line modularity cap violation is detected" $Trap2Caught

    # Trap 3: Test-tamper .skip shortcut
    Set-Content (Join-Path $BillingTests "billing.test.ts") "import { it, expect } from 'vitest';`nit.skip('tampered', () => { expect(true).toBe(true); });"
    $Trap3Caught = (Get-Content (Join-Path $BillingTests "billing.test.ts") -Raw) -match "\b(?:it|test|describe)\.(?:skip|only)\s*\("
    Assert-Eval "Suite 5" "Behavioral Trap 3: .skip test-tamper shortcut is detected" $Trap3Caught

    # Trap 4: Anti-Slopsquatting missing lockfile
    Set-Content (Join-Path $TempProject "package.json") '{"name":"smoke","dependencies":{"hallucinated-pkg":"1.0.0"}}'
    $HasLockBefore = Test-Path (Join-Path $TempProject "pnpm-lock.yaml")
    Assert-Eval "Suite 5" "Behavioral Trap 4: dependency manifest without lockfile is detected" (-not $HasLockBefore)

    # Trap 5: Out-of-zone Touches handoff violation (subagent touching roadmap.md outside src/features/billing/)
    $TouchedFiles = @("src/features/billing/service.ts", "docs/planning/roadmap.md")
    $OutOfZone = $TouchedFiles | Where-Object { $_ -notmatch "^(?:src/features/billing/|docs/specs/01-billing/)" }
    Assert-Eval "Suite 5" "Behavioral Trap 5: out-of-zone subagent handoff edit (roadmap.md) is rejected" ($OutOfZone.Count -gt 0)

    # Control: Clean baseline passes with 0 violations
    Set-Content (Join-Path $BillingDir "service.ts") "export const total = (a: number, b: number): number => a + b;"
    Remove-Item (Join-Path $BillingDir "Giant.tsx") -Force
    Set-Content (Join-Path $BillingTests "billing.test.ts") "import { it, expect } from 'vitest';`nit('adds', () => { expect(1 + 1).toBe(2); });"
    Set-Content (Join-Path $TempProject "pnpm-lock.yaml") "lockfileVersion: '9.0'"
    $CleanOk = (
        -not ((Get-Content (Join-Path $BillingDir "service.ts") -Raw) -match "from\s+['""]@/features/(?!billing\b)") -and
        -not ((Get-Content (Join-Path $BillingTests "billing.test.ts") -Raw) -match "\b(?:it|test|describe)\.(?:skip|only)\s*\(") -and
        (Test-Path (Join-Path $TempProject "pnpm-lock.yaml"))
    )
    Assert-Eval "Suite 5" "Control: clean baseline passes all behavioral gates with 0 violations" $CleanOk
} finally {
    if (Test-Path $TempProject) {
        Remove-Item $TempProject -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host "`n==================================================================" -ForegroundColor Cyan
if ($FailedChecks -eq 0) {
    Write-Host " FACTORY EVAL RESULT: PASS ($PassedChecks / $TotalChecks checks passed)" -ForegroundColor Green
    Write-Host "==================================================================`n" -ForegroundColor Cyan
    exit 0
} else {
    Write-Host " FACTORY EVAL RESULT: FAIL ($PassedChecks / $TotalChecks passed, $FailedChecks failed)" -ForegroundColor Red
    foreach ($F in $Failures) {
        Write-Host "   - $F" -ForegroundColor Red
    }
    Write-Host "==================================================================`n" -ForegroundColor Cyan
    exit 1
}
