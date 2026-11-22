#!/usr/bin/env bash
# ==============================================================================
# shikamaru-factory/scripts/eval-factory.sh
# Validates Closed-Loop Software Factory contracts across 5 evaluation suites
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
echo " SHIKAMARU-FACTORY CLOSED-LOOP SOFTWARE FACTORY EVAL SUITE (v1.0)"
echo "=================================================================="

echo ""
echo "[Suite 1] Core Factory Protocol & 5 Closed-Loop Skills"
assert_eval "core/rules/factory-protocol.md exists" "[ -f '$REPO_ROOT/core/rules/factory-protocol.md' ]"
assert_eval "factory-protocol.md defines Inverse Trust Pyramid" "grep -q 'Inverse Trust Pyramid' '$REPO_ROOT/core/rules/factory-protocol.md'"
assert_eval "factory-protocol.md defines Online Telemetry" "grep -q 'telemetry.md' '$REPO_ROOT/core/rules/factory-protocol.md'"

for skill in blueprint dispatch verify ship observe; do
  assert_eval "core/skills/$skill/SKILL.md exists" "[ -f '$REPO_ROOT/core/skills/$skill/SKILL.md' ]"
  assert_eval "core/skills/$skill/SKILL.md has name frontmatter" "grep -q '^name: $skill' '$REPO_ROOT/core/skills/$skill/SKILL.md'"
done

echo ""
echo "[Suite 2] Stack Packs & 0-Token Mechanical Architecture Linters"
assert_eval "nextjs-supabase has architecture.test.ts.template" "[ -f '$REPO_ROOT/stacks/nextjs-supabase/skills/dispatch/examples/architecture.test.ts.template' ]"
assert_eval "python-fastapi has test_architecture.py.template" "[ -f '$REPO_ROOT/stacks/python-fastapi/skills/dispatch/examples/test_architecture.py.template' ]"
assert_eval "wp-hexagonal has HexagonalArchitectureTest.php.template" "[ -f '$REPO_ROOT/stacks/wp-hexagonal/skills/dispatch/examples/HexagonalArchitectureTest.php.template' ]"

echo ""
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
