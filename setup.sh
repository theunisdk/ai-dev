#!/usr/bin/env bash
# Machine setup for this toolkit: install every mod in mods/ from this checkout's
# marketplace (.claude-plugin/marketplace.json). Claude Code reads those mods in place
# from the checkout, so a pull updates them. Idempotent — run it after every pull that
# adds a mod.
#
# Skills come from the skills library (tdk-za/skills); its skills-sync links them into
# ~/.claude/skills.
#
#   git clone git@github.com:theunisdk/ai-dev.git && cd ai-dev && ./setup.sh
set -uo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST_ROOT="$HOME/.claude/skills"

# Links an older setup.sh made into ai-dev/skills now point at nothing. skills-sync
# takes over each one whose skill is listed for this machine.
old_links=0
if [ -d "$DEST_ROOT" ] && [ ! -r "$DEST_ROOT" ]; then
  echo "  ! cannot read $DEST_ROOT — could not check for old skill links"
fi
for dest in "$DEST_ROOT"/*; do
  [ -L "$dest" ] || continue
  case "$(readlink "$dest")" in
    "$REPO_DIR"/skills/* | "$HOME"/dev/private/ai-dev/skills/*)
      echo "  ! $(basename "$dest"): old link into ai-dev/skills — run skills-sync (tdk-za/skills) to take it over"
      old_links=$((old_links + 1)) ;;
  esac
done
echo "old ai-dev skill links: $old_links"

if command -v claude >/dev/null 2>&1; then
  for src in "$REPO_DIR"/mods/*/; do
    [ -f "$src/.claude-plugin/plugin.json" ] || continue
    name="$(basename "$src")"
    # A link left by an older setup.sh would load the mod a second time beside the install.
    if [ "$(readlink "$DEST_ROOT/$name" 2>/dev/null)" = "${src%/}" ]; then
      rm "$DEST_ROOT/$name" && echo "  - removed old link $name"
    fi
    if claude plugin install "$name" --marketplace "$REPO_DIR" >/dev/null 2>&1; then
      echo "  ✓ mod $name"
    else
      echo "  ! mod $name: install failed — run: claude plugin install $name --marketplace '$REPO_DIR'"
    fi
  done
else
  echo "note: claude CLI not on PATH — mods not installed (install Claude Code, then re-run ./setup.sh)"
fi

command -v codex >/dev/null 2>&1 || echo "note: codex CLI not on PATH — the review kit needs it (then: codex login)"
command -v jq >/dev/null 2>&1 || echo "note: jq not installed — the review kit needs it"
exit 0
