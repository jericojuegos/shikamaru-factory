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

foreach ($Skill in @("blueprint", "dispatch", "verify", "ship", "observe")) {
    $SkillPath = Join-Path $RepoRoot ".agents\skills\$Skill\SKILL.md"
    Assert-Eval "Suite 1" ".agents/skills/$Skill/SKILL.md exists" (Test-Path $SkillPath)
    if (Test-Path $SkillPath) {
        $Sc = Get-Content $SkillPath -Raw
        Assert-Eval "Suite 1" ".agents/skills/$Skill/SKILL.md has valid name & description frontmatter" (
            ($Sc -match "(?m)^name:\s*$Skill\s*$") -and ($Sc -match "(?m)^description:")
        )
    }
}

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

$VerifyContent = Get-Content (Join-Path $RepoRoot ".agents\skills\verify\SKILL.md") -Raw
Assert-Eval "Suite 3" "verify enforces Mandatory evidence/*.png Hard Gate & Online Run Telemetry Scorecard" (
    ($VerifyContent -match "Hard Gate.*Mandatory.*evidence/\*\.png") -and ($VerifyContent -match "Online Run Telemetry Scorecard")
)

$ObserveContent = Get-Content (Join-Path $RepoRoot ".agents\skills\observe\SKILL.md") -Raw
Assert-Eval "Suite 3" "observe prioritizes upgrading 0-Token Mechanical Architecture Linters" (
    $ObserveContent -match "UPGRADE.*MECHANICAL LINTER"
)

$ShipContent = Get-Content (Join-Path $RepoRoot ".agents\skills\ship\SKILL.md") -Raw
Assert-Eval "Suite 3" "ship defaults to Remote PR creation (gh pr create) with optional --local review fallback" (
    ($ShipContent -match "gh pr create") -and ($ShipContent -match "--local")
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
        (Test-Path (Join-Path $TempProject ".agents\skills\observe\SKILL.md"))
    )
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
