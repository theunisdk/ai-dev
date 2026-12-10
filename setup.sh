#!/usr/bin/env bash
# Machine setup for this toolkit: install every mod in mods/ from this checkout's
# marketplace (.claude-plugin/marketplace.json). Claude Code reads those mods in place
# from the checkout, so a pull updates them. Idempotent — run it after every pull that
# adds a mod.
#
# Skills no longer live here: they are in the skills library (tdk-za/skills), and its
# skills-sync links them into ~/.claude/skills.
#
#   git clone git@github.com:theunisdk/ai-dev.git && cd ai-dev && ./setup.sh
set -uo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
DEST_ROOT="$HOME/.claude/skills"

# Links an older setup.sh made into this repo's skills/ now point at nothing.
# skills-sync takes over each one whose skill is listed for this machine.
for dest in "$DEST_ROOT"/*; do
  [ -L "$dest" ] || continue
  case "$(readlink "$dest")" in
    "$REPO_DIR"/skills/*)
      echo "  ! $(basename "$dest"): old link into ai-dev/skills — run skills-sync (tdk-za/skills) to take it over" ;;
  esac
done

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
