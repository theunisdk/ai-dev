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

### Skills — moved

The Claude Code skills that were authored here (`agent-audit`, `check-claude-ext-backdoor`,
`humanize-writing`, the `nldr-*` docs and app-audit skills, `review-kit-install`,
`store-release`, `tdk-1-start`, `tdk-2-push-review`, `tdk-3-is-pm`) now live in the private
skills library, **[tdk-za/skills](https://github.com/tdk-za/skills)**, under `library/`. Its
`skills-sync` links them into `~/.claude/skills` and takes over the links this repo's old
`setup.sh` made. Edit them there; see that repo's README to set a machine up. The hourly
agent audit is installed with `~/.claude/skills/agent-audit/install-schedule.sh`.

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

On a machine with this repo cloned, `./setup.sh` (idempotent; re-run after any
pull) installs every mod from the checkout instead; Claude Code then reads them in
place, so a `git pull` updates them. Either way, run `/reload-plugins` in a session
that is already open.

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
