---
name: review-kit-install
description: Use when the user asks to implement, install, add, or set up "the review kit", "the codex review pipeline", or "pre-PR review" in a repository that doesn't have it yet. Bootstraps the kit from the theunisdk/codex-review-kit hub and then adapts it to the repo properly. Not for repos that already have .review/ — there, use the repo's own /review-onboard or scripts/review-update.sh.
user-invocable: true
---

# review-kit-install

Install the codex review kit (multi-lens pre-PR review: parallel Codex lenses
→ Claude adjudication → a PR gate) into the current repository, as a spoke of
the shared hub. The gate is CodeRabbit, or, in a repo that declares
`CodeRabbit: none`, the adjudicated `/review` verdict on the PR's head.

**The hub:** `github.com/theunisdk/codex-review-kit`.
Prefer a local clone if one exists (commonly `~/dev/private/codex-review-kit`);
the public GitHub repo is the fallback and always works.

## Steps

1. **Preconditions**: inside a git repo; `git`, `jq`, and `codex`
   (authenticated) on PATH, and `gh` for step 2's PR check. If
   `.review/rubric.md` already exists, stop — this repo has the kit; run
   `scripts/review-update.sh` to update it instead.

2. **Settle whether the repo uses CodeRabbit.** Signs it does: a CodeRabbit
   config at the root (`.coderabbit.yaml`, `.coderabbit.yml`,
   `.coderabbit.config.ts`, or undotted `coderabbit.yaml`/`coderabbit.yml`),
   or CodeRabbit activity on recent PRs:
   ```bash
   gh pr list --state all -L 10 --json reviews,comments \
     -q '[.[] | (.reviews[].author.login // empty, .comments[].author.login // empty)] | map(select(test("coderabbit";"i"))) | length'
   ```
   A count of 0, or a `gh` error, is no sign either way: a clean CodeRabbit
   pass can leave only a commit status. A line reading exactly
   `CodeRabbit: none`, on its own and outside fenced code and the kit's
   managed block, in the root `AGENTS.md` or `CLAUDE.md` means it already
   opted out. With no sign either way, or signs both ways, ask the user. A
   repo without CodeRabbit adds `--no-coderabbit` to the updater and to the
   installer in step 3: the updater writes that line to the root `AGENTS.md`
   and seeds no `.coderabbit.yaml`, and the installer's pointer block names the
   `/review` verdict as the gate. Neither deletes an existing CodeRabbit config.

3. **Bootstrap** the machinery and templates (with `--no-coderabbit` per
   step 2; an updater older than v1.10.0 rejects it, so pull the clone first):
   ```bash
   # local hub clone:
   git -C ~/dev/private/codex-review-kit pull --ff-only \
     && bash ~/dev/private/codex-review-kit/scripts/review-update.sh --init
   # or, no local clone — fetch the latest release, never `main`:
   KIT=https://github.com/theunisdk/codex-review-kit
   TAG=$(git ls-remote --tags --refs --sort=-v:refname "$KIT" 'v*' | head -1 | sed 's|.*refs/tags/||')
   curl -fsSL "https://raw.githubusercontent.com/theunisdk/codex-review-kit/$TAG/scripts/review-update.sh" -o /tmp/ru.sh
   bash /tmp/ru.sh --init          # read /tmp/ru.sh first; it runs as you
   ```
   Then `./scripts/review-install.sh` (per-machine: codex profile pinned to
   the fleet-standard model, git hooks, AGENTS.md/CLAUDE.md pointers). It
   takes `--check`, `--no-coderabbit` and `--help`; any other argument exits 64.
   Confirm the gate with `./scripts/review.sh --coderabbit`: its
   `review-coderabbit:` line exits 0 (`in use`), 3 (`none`) or 1 (`unknown`).
   Resolve `unknown`, or an answer that contradicts step 2, before going on.

4. **Adapt — this is where the value is.** The bootstrap put
   `.claude/commands/review-onboard.md` in the repo. Follow it exactly: it
   covers the stack survey, verified analyzer wiring, the grounded rubric
   (its law: every house rule cites code you actually read — an invented
   rule is worse than none), per-lens hazard overlays, misfire facts, the
   fire drill, and the commit. Read the repo's new `REVIEW.md` and
   `OPERATING.md` for the system you are wiring up.

5. **Report** to the user what the onboard command's final step specifies:
   the grounded house rules with evidence, anything you could not ground,
   and the fire-drill outcome. Also say which gate the repo ended up with:
   CodeRabbit, or the `/review` verdict under `CodeRabbit: none`.
