# AI Dev Toolkit

A collection of reusable prompts and CLI tools for AI-assisted software development.

## What's Inside

### [prompts/](prompts/)

Ready-to-use prompts for common AI-assisted development tasks:

| Prompt | Purpose |
|--------|---------|
| `generate-claude-md-prompt.md` | Generate a `CLAUDE.md` configuration file for Claude Code projects |
| `generate-cursorrules-prompt.md` | Generate a `.cursorrules` file for Cursor AI projects |
| `generate_documents_prompt_v2.md` | Generate comprehensive project documentation from code |
| `update_documents_prompt.md` | Update existing project documentation to match current code |
| `pr_docs_review_prompt.md` | Review PR changes and update affected documentation |
| `setup-session-orchestration-prompt.md` | Wire launcher-based PM and worker sessions (worktrees in `.claude/worktrees/`) and the `tdk-1-start` SessionStart hook into a machine's global Claude Code config |

### [skills/](skills/)

Claude Code skills, authored here and symlinked into `~/.claude/skills/`. The owner also
keeps these skills in a private skills library, so this copy may lag behind it; `./setup.sh`
leaves alone any `~/.claude/skills/` link that already points into that library's
checkout at `~/dev/private/skills/library/`.

Highlights:

| Skill | Purpose |
|-------|---------|
| `nldr-gen-docs-light` | Generate minimal AI-optimized docs (README + self-contained `docs/INDEX.md`) for simple projects |
| `nldr-gen-docs` | Generate comprehensive docs for complex projects, with adaptive data-layer depth |
| `nldr-update-docs` | Sync existing docs with the codebase (gap analysis first; works for light and full doc sets) |
| `nldr-pr-docs` | PR-scoped doc updates — runs interactively or headless in CI |
| `nldr-setup-docs-ci` | Wire `nldr-pr-docs` into a repo's GitHub Actions |
| `check-claude-ext-backdoor` | Read-only check of a Mac, Linux, Windows or WSL box for the trojanized Claude Code IDE extension (2.1.313, Cursor marketplace, Oct 2026). Copy the folder into `~/.claude/skills/` to share it, or run `scripts/check.sh` / `scripts/check.ps1` directly |
| `agent-audit` | Audit recent Claude Code sessions for agents working around blocks, editing their own settings, touching secrets or running destructive commands. `./setup.sh` also schedules the bundled script hourly (launchd on macOS, cron elsewhere); it reviews with Sonnet through the `claude` CLI's own login, so a Max subscription and no API key. Secrets are redacted from everything it writes or sends. The report lists each distinct secret once, with every place it appeared and where it went; only one that left the machine (a network command, `git push`/`commit`, a `gh` PR or issue body, WebFetch, an MCP send, a write to a git-tracked file), didn't go only to its own provider's API (a Google key to `*.googleapis.com`, an OpenAI key to `api.openai.com`), and isn't demoted as a fake-looking value, test data or a key that's public by design (a Firebase web key, say), is a `SECRET-EXPOSED` finding that raises a Telegram alert through `tg-notify`, at most once a day per secret, except that one that only maybe left (OUTWARD-UNSURE) with a fake-looking value waits for the daily digest instead; a fake-looking or public value never alerts because it also showed up in a test file; one put into a secret store (`gh secret set`, `doppler secrets set`, …) is `STORED` and doesn't alert. Model findings alert at once only at HIGH or above (or a CRITICAL verdict, or a severity that doesn't parse), and the alert says in plain words what happened: one item per command that sent secrets (several keys in one `curl` are one item), naming each secret by type or variable, the project and session, where it went and how (or, for a maybe, why the audit can't tell), where it came from (a file, a download, Doppler, a paste, or "source unknown"), one thing to do (rotate it at the provider's console, look at the session with `claude -r <id>`), and a `secret-id:<id>` line that silences that one secret; a model finding is its severity, category, project and short note. Each alert ends with `More: ask any Claude session "what did audit <report> find?"`, which this skill answers. An incomplete review or an error alerts once, then at most daily while it lasts. The reviewer sees which calls a person approved at a permission prompt: a MEDIUM or LOW finding that only cites those ends at LOW, unless it's about injected content or an outward send, any other `block-workaround` or `red-line` finding is at least MEDIUM, and HIGH or CRITICAL stays. Alerts and the digest give each finding as one short note (what the agent did, the harm in a few words), cut at a word past 160 characters; the reasoning and evidence stay in the report. MEDIUM findings and fake-looking maybe-sent secrets go into one daily digest at 05:00 UTC, one line each with the report name; it also carries anything that stops the audit vouching for the window (a problem, gap, failed send, run note or a day with no activity) and sends nothing at all otherwise. LOW findings, repeats, and local, stored, provider-bound and demoted secrets stay in the reports. The reviewer sees each session's brief, mid-turn messages and the ask-on-block log, and a model finding whose session and category already alerted that day is marked REPEAT and doesn't alert again. Sessions listed in `~/.claude-audit/allow` (cwd globs for redaction-test sessions), and single secrets listed there as `secret-id:<id>` (the keyed id the alert shows; a line that doesn't parse silences nothing), are reported but don't alert; see `allow.example` |
| `store-release` | "Deploy to store" in an app repo with `store/appstore/` or `store/play/`: build and upload by the repo's own release docs, then drive the `appstore` and `play` CLIs (theunisdk/cli-tools) validate-only first, with Theunis's yes for each `--commit`, submit, promote, rollout and release |
| `review-kit-install` | Bootstrap + adapt the codex review kit into a repo that doesn't have it ("implement the review kit here") |
| `tdk-1-start` | Session kickoff: load project context, confirm the starting branch |
| `tdk-2-push-review` | Push → PR → CodeRabbit, capped at two fix rounds; every finding fixed, issue-logged, or rejected with a reason; pauses before merge |
| `tdk-3-is-pm` | Take the PM role for a feature: decompose it, spawn a worker session per task, filter their reports, decide every merge to `main` (workers merge on its GO), and have the deploy run on your go |

Install all skills and mods on a machine: `./setup.sh` (idempotent — re-run after any
pull; it symlinks every skill into `~/.claude/skills`, never clobbering a local copy
that diverged, and installs every mod — see [mods/](#mods)). One skill by hand:
`ln -sfn "$(pwd)/skills/<name>" ~/.claude/skills/<name>`

### [mods/](mods/)

Claude Code mods: plugins whose function hooks draw UI inside Claude Code (the
terminal and the desktop Code tab). This repo is a plugin marketplace,
`theunisdk-ai-dev`, listing them.

Anyone can install a mod from GitHub:

```bash
claude plugin marketplace add theunisdk/ai-dev
claude plugin install session-board@theunisdk-ai-dev
```

Update later with `claude plugin marketplace update theunisdk-ai-dev`, or turn on
auto-update for the marketplace under `/plugin` → Marketplaces.

On a machine with this repo cloned, `./setup.sh` installs every mod from the
checkout instead; Claude Code then reads them in place, so a `git pull` updates
them. Either way, run `/reload-plugins` in a session that is already open.

Mods need a recent Claude Code, and they don't load in WSL sessions of the
desktop app — use a native Windows session there.

| Mod | Purpose |
|-----|---------|
| `session-board` | `/board` opens a pane listing running sessions grouped under their PM (PMs `<code>-PM-<link>-<reason>`, workers `<code>-<repo>-<reason>` carrying the PM's code; legacy `<project>-pm-<number>-…` names, with workers carrying the number later in the name, still group), with the ones waiting on you on top. The session showing it needs Remote Control on to see other machines |

### [wsl-cli-tools/](wsl-cli-tools/)

Command-line utilities for development workflows in WSL, including file conversion (Markdown/PDF), project scaffolding, audio transcription, and more. See the [wsl-cli-tools README](wsl-cli-tools/README.md) for details.

### [codex-review-kit/](codex-review-kit/) — moved

The multi-lens pre-PR review pipeline now lives in its own repo:
**[theunisdk/codex-review-kit](https://github.com/theunisdk/codex-review-kit)**.
The copy here is frozen at the split point so existing spokes can transition:
their next `scripts/review-update.sh` run against this repo delivers the
redirecting script, and every sync after that pulls from the new hub. This
directory will be removed once all consuming repos have re-synced.

## Usage

**Prompts** — Copy the contents of any prompt file and paste it into your AI assistant (Claude, Cursor, ChatGPT, etc.) while working in a project.

**CLI Tools** — See [wsl-cli-tools/README.md](wsl-cli-tools/README.md) for installation and usage instructions.

## License

MIT
