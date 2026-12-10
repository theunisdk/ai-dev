#!/usr/bin/env bash
# Runs setup.sh under a scratch HOME, with crontab, launchctl and claude stubbed, and
# checks that it leaves skill links into the skills library (and the library's audit
# schedule) alone and still links, refreshes and protects everything else.
#
#   tests/setup-library-links.sh
set -uo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SCRATCH="$(mktemp -d)" || exit 1
trap 'rm -rf "$SCRATCH"' EXIT

H="$SCRATCH/home dir"
STUBS="$SCRATCH/stubs"
REAL_SKILLS="$SCRATCH/real skills"
LIB="$H/dev/private/skills/library"
SK="$H/.claude/skills"
mkdir -p "$STUBS" "$SK/humanize-writing" "$H/dev/private" "$REAL_SKILLS/library/agent-audit" \
  "$REAL_SKILLS/library/tdk-1-start" "$H/elsewhere/tdk-2-push-review" \
  "$REAL_SKILLS/library-old/tdk-3-is-pm" || exit 1
# ~/dev/private/skills is itself a link, as when the library lives on another disk.
ln -s "$REAL_SKILLS" "$H/dev/private/skills" || exit 1
REAL_LIB="$(cd "$LIB" && pwd -P)" || exit 1

cat > "$STUBS/crontab" <<'EOF'
#!/usr/bin/env bash
if [ "${1:-}" = "-l" ]; then echo "no crontab for test" >&2; exit 1; fi
cat > "$HOME/crontab.out"
EOF
printf '#!/usr/bin/env bash\necho "launchctl stub" >&2; exit 1\n' > "$STUBS/launchctl"
printf '#!/usr/bin/env bash\nexit 0\n' > "$STUBS/claude"
printf '#!/usr/bin/env bash\ntouch "$HOME/library-schedule.ran"\n' > "$LIB/agent-audit/install-schedule.sh"
chmod +x "$STUBS/crontab" "$STUBS/launchctl" "$STUBS/claude" "$LIB/agent-audit/install-schedule.sh" || exit 1

ln -s "$LIB/agent-audit" "$SK/agent-audit" &&
  ln -s "$REAL_LIB/tdk-1-start/" "$SK/tdk-1-start" &&
  ln -s "$H/elsewhere/tdk-2-push-review" "$SK/tdk-2-push-review" &&
  ln -s "$LIB-old/tdk-3-is-pm" "$SK/tdk-3-is-pm" &&
  touch "$SK/humanize-writing/local-edit" "$LIB/agent-audit/claude_session_audit.py" || exit 1

PY_DIR="$(dirname "$(python3 -c 'import sys; print(sys.executable)' 2>/dev/null || echo /usr/bin/python3)")"
fail=0
check() { if eval "$2"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }
run() {
  rm -f "$H/crontab.out" "$H/library-schedule.ran" "$H/Library/LaunchAgents/com.theunisdk.claude-audit.plist"
  out="$(env -i HOME="$1" PATH="$STUBS:$PY_DIR:/usr/bin:/bin" TERM=dumb bash "$REPO_DIR/setup.sh" 2>&1)"
  local rc=$?
  echo "--- run with HOME=$1"; printf '%s\n' "$out" | sed 's/^/    /'
  check "setup.sh exits 0" '[ "$rc" -eq 0 ]'
}
schedule_installed() {
  if [ "$(uname)" = "Darwin" ]; then [ -f "$H/Library/LaunchAgents/com.theunisdk.claude-audit.plist" ]
  else grep -q "# claude-session-audit" "$H/crontab.out" 2>/dev/null; fi
}

# A trailing slash on HOME must not hide the library links.
for home in "$H/" "$H"; do
  run "$home"
  check "agent-audit library link untouched" '[ "$(readlink "$SK/agent-audit")" = "$LIB/agent-audit" ]'
  check "tdk-1-start link by physical path untouched" '[ "$(readlink "$SK/tdk-1-start")" = "$REAL_LIB/tdk-1-start/" ]'
  check "library links reported as managed" \
    '[ "$(printf "%s\n" "$out" | grep -c ": managed by the skills library, left alone")" -eq 2 ]'
  check "summary counts managed links" \
    'printf "%s\n" "$out" | grep -q "^skills: .*, 2 managed by the skills library$"'
  check "audit schedule installed from the library copy, not the repo's" \
    '[ -f "$H/library-schedule.ran" ] && ! schedule_installed'
  check "link elsewhere refreshed into the repo" \
    '[ "$(readlink "$SK/tdk-2-push-review")" = "$REPO_DIR/skills/tdk-2-push-review" ]'
  check "lookalike library path refreshed into the repo" \
    '[ "$(readlink "$SK/tdk-3-is-pm")" = "$REPO_DIR/skills/tdk-3-is-pm" ]'
  check "real directory kept and reported" \
    '[ ! -L "$SK/humanize-writing" ] && [ -f "$SK/humanize-writing/local-edit" ] && printf "%s\n" "$out" | grep -q "humanize-writing: real directory"'
  check "missing skill linked" '[ "$(readlink "$SK/store-release")" = "$REPO_DIR/skills/store-release" ]'
done

# Without any library link, setup.sh behaves as it did before the guard.
rm "$SK/agent-audit" "$SK/tdk-1-start"
run "$H"
check "no managed count without library links" \
  'printf "%s\n" "$out" | grep -qx "skills: 2 linked, [0-9]* refreshed, 1 conflict(s)"'
check "agent-audit linked into the repo" '[ "$(readlink "$SK/agent-audit")" = "$REPO_DIR/skills/agent-audit" ]'
check "audit schedule installed from the repo" 'schedule_installed && [ ! -f "$H/library-schedule.ran" ]'

# Library not cloned: a link into it dangles but is still left alone, its schedule
# install fails visibly, and other absolute links are still refreshed.
rm "$H/dev/private/skills" "$SK/agent-audit" && ln -s "$LIB/agent-audit" "$SK/agent-audit" &&
  ln -sfn "$H/elsewhere/tdk-2-push-review" "$SK/tdk-2-push-review" || exit 1
run "$H"
check "dangling library link untouched" '[ "$(readlink "$SK/agent-audit")" = "$LIB/agent-audit" ]'
check "only the dangling link reported as managed" \
  'printf "%s\n" "$out" | grep -q "^skills: .*, 1 managed by the skills library$"'
check "failed library schedule install is visible" \
  'printf "%s\n" "$out" | grep -q "agent-audit/install-schedule.sh: No such file or directory" && ! schedule_installed'
check "link elsewhere refreshed with no library present" \
  '[ "$(readlink "$SK/tdk-2-push-review")" = "$REPO_DIR/skills/tdk-2-push-review" ]'

exit "$fail"
