#!/usr/bin/env bash
# ==============================================================================
# shikamaru-factory/scripts/sync-factory.sh
# Deploys the Closed-Loop Software Factory Engine (core + stack pack) into a repo
# ==============================================================================
set -euo pipefail

PROJECT_PATH=${1:-}
STACK=${2:-nextjs-supabase}
FLAG=${3:-}

if [ -z "$PROJECT_PATH" ]; then
  echo "Usage: bash scripts/sync-factory.sh <project-path> [stack-name] [--local-exclude]"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
CORE_DIR="$REPO_ROOT/core"

mkdir -p "$PROJECT_PATH"
TARGET_ROOT="$(cd "$PROJECT_PATH" && pwd)"
PROJECT_NAME="$(basename "$TARGET_ROOT")"
TODAY="$(date +%Y-%m-%d)"

IFS=',' read -ra STACK_LIST <<< "$STACK"
PRIMARY_STACK="${STACK_LIST[0]}"
PRIMARY_DIR="$REPO_ROOT/stacks/$PRIMARY_STACK"

mkdir -p "$TARGET_ROOT/.agents/rules" \
         "$TARGET_ROOT/.agents/skills" \
         "$TARGET_ROOT/docs/foundation" \
         "$TARGET_ROOT/docs/planning" \
         "$TARGET_ROOT/docs/specs"

cp "$CORE_DIR/rules/"* "$TARGET_ROOT/.agents/rules/"
cp -r "$CORE_DIR/skills/"* "$TARGET_ROOT/.agents/skills/"

for S in "${STACK_LIST[@]}"; do
  S_DIR="$REPO_ROOT/stacks/$S"
  if [ "$S" = "$PRIMARY_STACK" ]; then
    cp "$S_DIR/rules/"* "$TARGET_ROOT/.agents/rules/"
  fi
  [ -d "$S_DIR/skills" ] && cp -r "$S_DIR/skills/"* "$TARGET_ROOT/.agents/skills/"
done

[ ! -f "$TARGET_ROOT/AGENTS.md" ] && sed -e "s/\[PROJECT NAME\]/$PROJECT_NAME/g" -e "s/\[Project Name\]/$PROJECT_NAME/g" -e "s/YYYY-MM-DD/$TODAY/g" "$PRIMARY_DIR/AGENTS.md.template" > "$TARGET_ROOT/AGENTS.md"
[ ! -f "$TARGET_ROOT/CLAUDE.md" ] && cp "$CORE_DIR/templates/CLAUDE.md.template" "$TARGET_ROOT/CLAUDE.md"
[ ! -f "$TARGET_ROOT/docs/INDEX.md" ] && cp "$CORE_DIR/templates/INDEX.md.template" "$TARGET_ROOT/docs/INDEX.md"
[ ! -f "$TARGET_ROOT/docs/planning/issues.md" ] && cp "$CORE_DIR/templates/issues.md.template" "$TARGET_ROOT/docs/planning/issues.md"
[ ! -f "$TARGET_ROOT/docs/planning/telemetry.md" ] && sed "s/YYYY-MM-DD/$TODAY/g" "$CORE_DIR/templates/telemetry.md.template" > "$TARGET_ROOT/docs/planning/telemetry.md"

if [ "$FLAG" = "--local-exclude" ]; then
  [ ! -d "$TARGET_ROOT/.git" ] && (cd "$TARGET_ROOT" && git init --quiet)
  mkdir -p "$TARGET_ROOT/.git/info"
  printf "\nAGENTS.md\nCLAUDE.md\n.agents/\ndocs/\n" >> "$TARGET_ROOT/.git/info/exclude"
fi

echo "✅ Factory Sync Complete! Run /blueprint -> /dispatch -> /verify -> /ship -> /observe"
