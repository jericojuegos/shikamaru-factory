#!/usr/bin/env bash
# ==============================================================================
# shikamaru-factory/scripts/eval-factory.sh
# Validates Universal Closed-Loop Software Factory contracts
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

TOTAL=0
PASSED=0
FAILED=0

assert_eval() {
  local name="$1"
  local condition="$2"
  TOTAL=$((TOTAL + 1))
  if eval "$condition"; then
    PASSED=$((PASSED + 1))
    echo "  [PASS] $name"
  else
    FAILED=$((FAILED + 1))
    echo "  [FAIL] $name"
  fi
}

echo ""
echo "=================================================================="
echo " SHIKAMARU-FACTORY UNIVERSAL SOFTWARE FACTORY EVAL SUITE (v1.0)"
echo "=================================================================="

assert_eval ".agents/rules/factory-protocol.md exists" "[ -f '$REPO_ROOT/.agents/rules/factory-protocol.md' ]"
assert_eval "No hardcoded stacks/ directory exists" "[ ! -d '$REPO_ROOT/stacks' ]"
assert_eval ".agents/templates/stack-rules.md.template exists" "[ -f '$REPO_ROOT/.agents/templates/stack-rules.md.template' ]"
assert_eval "blueprint unified spec.md.template exists" "[ -f '$REPO_ROOT/.agents/skills/blueprint/resources/spec.md.template' ]"

for skill in blueprint dispatch verify ship observe; do
  assert_eval ".agents/skills/$skill/SKILL.md exists" "[ -f '$REPO_ROOT/.agents/skills/$skill/SKILL.md' ]"
done
assert_eval "ship 5-layer walkthrough.html.template exists" "[ -f '$REPO_ROOT/.agents/skills/ship/resources/walkthrough.html.template' ]"
assert_eval "dispatch enforces Test Integrity & Anti-Slopsquatting" "grep -q 'Anti-Slopsquatting' '$REPO_ROOT/.agents/skills/dispatch/SKILL.md' && grep -q 'Red-First' '$REPO_ROOT/.agents/skills/dispatch/SKILL.md'"
assert_eval "verify enforces Gate Immutability & DOM overlap QA" "grep -q 'Gate & Test-Tamper Immutability' '$REPO_ROOT/.agents/skills/verify/SKILL.md' && grep -q 'getBoundingClientRect' '$REPO_ROOT/.agents/skills/verify/SKILL.md'"

echo "=================================================================="
if [ "$FAILED" -eq 0 ]; then
  echo " FACTORY EVAL RESULT: PASS ($PASSED / $TOTAL checks passed)"
  echo "=================================================================="
  exit 0
else
  echo " FACTORY EVAL RESULT: FAIL ($PASSED / $TOTAL passed, $FAILED failed)"
  echo "=================================================================="
  exit 1
fi
