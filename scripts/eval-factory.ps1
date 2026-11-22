<#
.SYNOPSIS
  Shikamaru-Factory Closed-Loop Software Factory Eval Suite (eval-factory.ps1)
  Validates Master Software Factory contracts across 5 automated evaluation suites:
    Suite 1: Core Factory Protocol (Inverse Trust Pyramid, Wave Isolation, Online Telemetry) & 5 Lifecycle Skills
    Suite 2: Stack Pack Structural, <= 80-Line Rule Cap & 0-Token Mechanical Architecture Linters
    Suite 3: Blueprint EARS Specification & Telemetry Templates
    Suite 4: INVENTORY.md Single Source of Truth & Zero Private Leaks
    Suite 5: End-to-End sync-factory Smoke Eval (isolated temp project assembly + cleanup)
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
Write-Host " SHIKAMARU-FACTORY CLOSED-LOOP SOFTWARE FACTORY EVAL SUITE (v1.0)" -ForegroundColor Cyan
Write-Host "==================================================================" -ForegroundColor Cyan

# ==============================================================================
# SUITE 1: Core Factory Protocol & 5 Closed-Loop Skills
# ==============================================================================
Write-Host "`n[Suite 1] Core Factory Protocol & 5 Closed-Loop Lifecycle Skills" -ForegroundColor Yellow

$ProtocolPath = Join-Path $RepoRoot "core\rules\factory-protocol.md"
Assert-Eval "Suite 1" "core/rules/factory-protocol.md exists" (Test-Path $ProtocolPath)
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
    $SkillPath = Join-Path $RepoRoot "core\skills\$Skill\SKILL.md"
    Assert-Eval "Suite 1" "core/skills/$Skill/SKILL.md exists" (Test-Path $SkillPath)
    if (Test-Path $SkillPath) {
        $Sc = Get-Content $SkillPath -Raw
        Assert-Eval "Suite 1" "core/skills/$Skill/SKILL.md has valid name & description frontmatter" (
            ($Sc -match "(?m)^name:\s*$Skill\s*$") -and ($Sc -match "(?m)^description:")
        )
    }
}

$VerifyContent = Get-Content (Join-Path $RepoRoot "core\skills\verify\SKILL.md") -Raw
Assert-Eval "Suite 1" "core/skills/verify/SKILL.md enforces Mandatory evidence/*.png Hard Gate & Online Run Telemetry Scorecard" (
    ($VerifyContent -match "Hard Gate.*Mandatory.*evidence/\*\.png") -and ($VerifyContent -match "Online Run Telemetry Scorecard")
)

$ObserveContent = Get-Content (Join-Path $RepoRoot "core\skills\observe\SKILL.md") -Raw
Assert-Eval "Suite 1" "core/skills/observe/SKILL.md prioritizes upgrading 0-Token Mechanical Architecture Linters" (
    $ObserveContent -match "UPGRADE.*MECHANICAL LINTER"
)

$BlueprintContent = Get-Content (Join-Path $RepoRoot "core\skills\blueprint\SKILL.md") -Raw
Assert-Eval "Suite 1" "core/skills/blueprint/SKILL.md supports GitHub Issue Ingestion (gh issue view)" (
    $BlueprintContent -match "gh issue view"
)

$DispatchContent = Get-Content (Join-Path $RepoRoot "core\skills\dispatch\SKILL.md") -Raw
Assert-Eval "Suite 1" "core/skills/dispatch/SKILL.md supports Git Worktree / Workspace: share parallel isolation" (
    ($DispatchContent -match 'Workspace:\s*"share"') -and ($DispatchContent -match "worktree")
)

# ==============================================================================
# SUITE 2: Stack Pack Structural, <= 80-Line Rule Cap & Mechanical Linters
# ==============================================================================
Write-Host "`n[Suite 2] Stack Pack Structural, <= 80-Line Rule Cap & Mechanical Linters" -ForegroundColor Yellow

$StackDirs = Get-ChildItem (Join-Path $RepoRoot "stacks") -Directory
Assert-Eval "Suite 2" "At least 3 public stack packs exist in stacks/" ($StackDirs.Count -ge 3)

foreach ($StackDir in $StackDirs) {
    $SName = $StackDir.Name
    $AgentsTpl = Join-Path $StackDir.FullName "AGENTS.md.template"
    $StackRules = Join-Path $StackDir.FullName "rules\stack-rules.md"

    Assert-Eval "Suite 2" "stacks/$SName/AGENTS.md.template exists" (Test-Path $AgentsTpl)
    Assert-Eval "Suite 2" "stacks/$SName/rules/stack-rules.md exists" (Test-Path $StackRules)

    if (Test-Path $StackRules) {
        $LineCount = (Get-Content $StackRules).Count
        Assert-Eval "Suite 2" "stacks/$SName/rules/stack-rules.md is ultra-lean (<= 80 lines: $LineCount)" ($LineCount -le 80)
    }
}

Assert-Eval "Suite 2" "nextjs-supabase has 0-token Mechanical Architecture Linter (architecture.test.ts.template)" (
    Test-Path (Join-Path $RepoRoot "stacks\nextjs-supabase\skills\dispatch\examples\architecture.test.ts.template")
)
Assert-Eval "Suite 2" "python-fastapi has 0-token Mechanical Architecture Linter (test_architecture.py.template)" (
    Test-Path (Join-Path $RepoRoot "stacks\python-fastapi\skills\dispatch\examples\test_architecture.py.template")
)
Assert-Eval "Suite 2" "wp-hexagonal has 0-token Mechanical Architecture Linter (HexagonalArchitectureTest.php.template)" (
    Test-Path (Join-Path $RepoRoot "stacks\wp-hexagonal\skills\dispatch\examples\HexagonalArchitectureTest.php.template")
)

# ==============================================================================
# SUITE 3: Blueprint Unified EARS Spec & Telemetry Templates
# ==============================================================================
Write-Host "`n[Suite 3] Blueprint Unified EARS Spec & Telemetry Templates" -ForegroundColor Yellow

$SpecTplPath = Join-Path $RepoRoot "core\skills\blueprint\resources\spec.md.template"
Assert-Eval "Suite 3" "blueprint unified resource spec.md.template exists" (Test-Path $SpecTplPath)
if (Test-Path $SpecTplPath) {
    $SpecLines = (Get-Content $SpecTplPath).Count
    Assert-Eval "Suite 3" "spec.md.template is ultra-lean (<= 100 lines: $SpecLines)" ($SpecLines -le 100)
}

foreach ($RootTpl in @("CLAUDE.md.template", "INDEX.md.template", "issues.md.template", "telemetry.md.template")) {
    $RootTplPath = Join-Path $RepoRoot "core\templates\$RootTpl"
    Assert-Eval "Suite 3" "core/templates/$RootTpl exists" (Test-Path $RootTplPath)
}

# ==============================================================================
# SUITE 4: INVENTORY.md Single Source of Truth Integrity
# ==============================================================================
Write-Host "`n[Suite 4] INVENTORY.md Single Source of Truth Integrity" -ForegroundColor Yellow

$InvPath = Join-Path $RepoRoot "INVENTORY.md"
Assert-Eval "Suite 4" "INVENTORY.md exists" (Test-Path $InvPath)
if (Test-Path $InvPath) {
    $InvContent = Get-Content $InvPath -Raw
    foreach ($StackDir in $StackDirs) {
        $SName = $StackDir.Name
        Assert-Eval "Suite 4" "INVENTORY.md catalogs stack '$SName'" ($InvContent -match [regex]::Escape("stacks/$SName/"))
    }
    Assert-Eval "Suite 4" "Zero private/company leaks in public INVENTORY.md" (
        -not ($InvContent -match "tangible")
    )
}

# ==============================================================================
# SUITE 5: End-to-End sync-factory Smoke Eval
# ==============================================================================
Write-Host "`n[Suite 5] End-to-End sync-factory Smoke Eval" -ForegroundColor Yellow

$TempProject = Join-Path ([System.IO.Path]::GetTempPath()) ("shikamaru-factory-eval-" + [System.Guid]::NewGuid().ToString("N").Substring(0, 8))
try {
    $SyncScript = Join-Path $RepoRoot "scripts\sync-factory.ps1"
    & $SyncScript -ProjectPath $TempProject -Stack "nextjs-supabase" -LocalExclude | Out-Null

    Assert-Eval "Suite 5" "sync-factory creates root AGENTS.md & CLAUDE.md" (
        (Test-Path (Join-Path $TempProject "AGENTS.md")) -and (Test-Path (Join-Path $TempProject "CLAUDE.md"))
    )
    Assert-Eval "Suite 5" "sync-factory creates docs/INDEX.md & docs/planning/telemetry.md" (
        (Test-Path (Join-Path $TempProject "docs\INDEX.md")) -and (Test-Path (Join-Path $TempProject "docs\planning\telemetry.md"))
    )
    Assert-Eval "Suite 5" "sync-factory syncs .agents/rules/factory-protocol.md & stack-rules.md" (
        (Test-Path (Join-Path $TempProject ".agents\rules\factory-protocol.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\rules\stack-rules.md"))
    )
    Assert-Eval "Suite 5" "sync-factory syncs all 5 factory skills (/blueprint, /dispatch, /verify, /ship, /observe)" (
        (Test-Path (Join-Path $TempProject ".agents\skills\blueprint\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\dispatch\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\verify\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\ship\SKILL.md")) -and
        (Test-Path (Join-Path $TempProject ".agents\skills\observe\SKILL.md"))
    )
    Assert-Eval "Suite 5" "sync-factory injects 0-token Mechanical Architecture Linter into .agents/skills/dispatch/examples/" (
        Test-Path (Join-Path $TempProject ".agents\skills\dispatch\examples\architecture.test.ts.template")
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
