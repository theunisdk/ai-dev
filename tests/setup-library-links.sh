#!/usr/bin/env bash
# Runs setup.sh under a scratch HOME, with crontab, launchctl and claude stubbed, and
# checks that it leaves skill links into the skills library alone and still links,
# refreshes and protects everything else.
#
#   tests/setup-library-links.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRATCH="$(mktemp -d)"
trap 'rm -rf "$SCRATCH"' EXIT

H="$SCRATCH/home"
STUBS="$SCRATCH/stubs"
LIB="$H/dev/private/skills/library"
SK="$H/.claude/skills"
mkdir -p "$STUBS" "$SK" "$LIB/agent-audit" "$LIB/tdk-1-start" "$H/elsewhere/tdk-2-push-review" \
  "$H/dev/private/skills/library-old/tdk-3-is-pm" "$SK/humanize-writing"
[ "$H" != "$HOME" ] || { echo "scratch HOME equals the real HOME" >&2; exit 1; }

cat > "$STUBS/crontab" <<'EOF'
#!/usr/bin/env bash
if [ "${1:-}" = "-l" ]; then echo "no crontab for test" >&2; exit 1; fi
cat > "$HOME/crontab.out"
EOF
printf '#!/usr/bin/env bash\necho "launchctl stub" >&2; exit 1\n' > "$STUBS/launchctl"
printf '#!/usr/bin/env bash\nexit 0\n' > "$STUBS/claude"
chmod +x "$STUBS/crontab" "$STUBS/launchctl" "$STUBS/claude"

ln -s "$LIB/agent-audit" "$SK/agent-audit"
ln -s "$LIB/tdk-1-start/" "$SK/tdk-1-start"
ln -s "$H/elsewhere/tdk-2-push-review" "$SK/tdk-2-push-review"
ln -s "$H/dev/private/skills/library-old/tdk-3-is-pm" "$SK/tdk-3-is-pm"
touch "$SK/humanize-writing/local-edit" "$LIB/agent-audit/claude_session_audit.py"

run() { env -i HOME="$H" PATH="$STUBS:/usr/bin:/bin" TERM=dumb bash "$REPO_DIR/setup.sh"; }

fail=0
check() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }

for pass in 1 2; do
  out="$(run 2>&1)"
  echo "--- run $pass"; printf '%s\n' "$out" | sed 's/^/    /'
  check "agent-audit library link untouched" '[ "$(readlink "$SK/agent-audit")" = "$LIB/agent-audit" ]'
  check "tdk-1-start library link untouched" '[ "$(readlink "$SK/tdk-1-start")" = "$LIB/tdk-1-start/" ]'
  check "library links reported as managed" \
    '[ "$(printf "%s\n" "$out" | grep -c "managed by the skills library, left alone")" -eq 2 ]'
  check "summary counts managed links" \
    'printf "%s\n" "$out" | grep -q "^skills: .*, 2 managed by the skills library$"'
  check "link elsewhere refreshed into the repo" \
    '[ "$(readlink "$SK/tdk-2-push-review")" = "$REPO_DIR/skills/tdk-2-push-review" ]'
  check "library-old lookalike refreshed into the repo" \
    '[ "$(readlink "$SK/tdk-3-is-pm")" = "$REPO_DIR/skills/tdk-3-is-pm" ]'
  check "real directory kept and reported" \
    '[ ! -L "$SK/humanize-writing" ] && [ -f "$SK/humanize-writing/local-edit" ] && printf "%s\n" "$out" | grep -q "humanize-writing: real directory"'
  check "missing skill linked" '[ "$(readlink "$SK/store-release")" = "$REPO_DIR/skills/store-release" ]'
  check "audit schedule went to the crontab stub" 'grep -q "# claude-session-audit" "$H/crontab.out"'
done

# Without any library link, the summary line is the one setup.sh printed before the guard.
rm "$SK/agent-audit" "$SK/tdk-1-start"
out="$(run 2>&1)"
check "no managed count without library links" \
  'printf "%s\n" "$out" | grep -qx "skills: 2 linked, [0-9]* refreshed, 1 conflict(s)"'

exit "$fail"
