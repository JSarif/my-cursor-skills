#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"
SKILLS_DST="$HOME/.cursor/skills"

SKILLS=(brainstorming context-compaction researching spec-writing writing-plans)

usage() {
    echo "Usage: $0 [--link]"
    echo ""
    echo "  --link   Symlink skills instead of copying (edits reflect in repo)"
    echo "  (default: copy)"
    exit 1
}

MODE="copy"
if [[ "${1:-}" == "--link" ]]; then
    MODE="link"
elif [[ -n "${1:-}" ]]; then
    usage
fi

if [[ ! -d "$SKILLS_DST" ]]; then
    echo "Error: $SKILLS_DST does not exist."
    echo "Install the superpowers plugin in Cursor first."
    exit 1
fi

echo "Installing skills to $SKILLS_DST ($MODE mode)..."
echo ""

for skill in "${SKILLS[@]}"; do
    src="$SKILLS_SRC/$skill"
    dst="$SKILLS_DST/$skill"

    if [[ ! -d "$src" ]]; then
        echo "  SKIP  $skill (not found in repo)"
        continue
    fi

    if [[ "$MODE" == "link" ]]; then
        rm -rf "$dst"
        ln -s "$src" "$dst"
        echo "  LINK  $skill -> $src"
    else
        rm -rf "$dst"
        cp -r "$src" "$dst"
        echo "  COPY  $skill"
    fi
done

echo ""
echo "Done. ${#SKILLS[@]} skills installed."
