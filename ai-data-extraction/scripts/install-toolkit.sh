#!/usr/bin/env bash
# Fetch or fast-forward the upstream ai-data-extraction toolkit.
#
# The toolkit is not vendored in this repository. This script clones it where
# the skill expects it (~/.local/share/ai-data-extraction, or
# $AI_DATA_EXTRACTION_HOME) and leaves updating to git.
#
# Usage:
#   install-toolkit.sh          install or fast-forward
#   install-toolkit.sh --check  print the path and HEAD; change nothing
set -euo pipefail

UPSTREAM="https://github.com/sybil-solutions/ai-data-extraction.git"
TARGET="${AI_DATA_EXTRACTION_HOME:-$HOME/.local/share/ai-data-extraction}"
MODE="install"

case "${1:-}" in
  --check) MODE="check" ;;
  "") ;;
  -h|--help) sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  *) echo "unknown option: $1" >&2; exit 2 ;;
esac

for tool in git python3; do
  command -v "$tool" >/dev/null 2>&1 || {
    echo "error: $tool not found" >&2
    exit 1
  }
done

# A path that exists but is not the toolkit is the one failure worth naming
# here: cloning over it would either lose the user's files or make git refuse
# halfway, and the message should say which.
verify() {
  [ -f "$TARGET/corpus_to_skills.py" ] || {
    echo "error: $TARGET does not look like the toolkit (no corpus_to_skills.py)" >&2
    exit 1
  }
}

if [ -d "$TARGET/.git" ]; then
  before="$(git -C "$TARGET" rev-parse --short HEAD)"
  if [ "$MODE" = check ]; then
    verify
    echo "installed: $TARGET ($before)"
    exit 0
  fi
  git -C "$TARGET" pull --ff-only --quiet
  echo "updated:   $TARGET ($before -> $(git -C "$TARGET" rev-parse --short HEAD))"
elif [ -e "$TARGET" ]; then
  echo "error: $TARGET exists but is not a git clone; move it aside first" >&2
  exit 1
else
  if [ "$MODE" = check ]; then
    echo "not installed: $TARGET" >&2
    exit 1
  fi
  mkdir -p "$(dirname "$TARGET")"
  git clone --quiet "$UPSTREAM" "$TARGET"
  echo "installed: $TARGET ($(git -C "$TARGET" rev-parse --short HEAD))"
fi

verify
echo "toolkit:   $TARGET"
echo "read:      $TARGET/README.md"
