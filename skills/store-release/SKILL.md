---
name: store-release
description: Use when asked to "deploy to store", "release to the App Store", "release to Play", "ship to the stores", "submit to the store" or "submit for review", or to push a store listing, release notes, What's New, screenshots or images, promote a build, or start, raise, halt or complete a staged or phased rollout, in any app repo (store/appstore/ and store/play/ metadata, the appstore and play CLIs).
---

# Store release

## Overview

A store release runs in three layers, and each has one source of truth:

| Layer | Source of truth |
|---|---|
| Build and upload (EAS build, eas submit, EAS workflows) | The app repo's own release docs |
| Store steps (`appstore`, `play`) | `appstore/README.md` and `play/README.md` on `theunisdk/cli-tools` origin/main |
| The app's listing, notes, screenshots | `store/appstore/` and `store/play/` in the app repo |

This skill gives the order and the safety rules. It does not repeat command detail. Read the
sources each run; they change.

**Core rule:** nothing reaches a store without Theunis's explicit yes, in this session, for that
one action, after he has seen its validate-only output.

## 1. Detect, and say what you found

Run from the app repo root. Doppler, which holds both CLIs' keys, is scoped by folder: the repo
must sit under `~/dev/noldor/` or `~/dev/private/`. A `doppler exited N` error means the folder is
out of scope, not a CLI bug; say so.

```bash
ls store/appstore/appstore.config.json store/play/play.config.json
command -v appstore play eas
git status --short store/
```

Classify each store as exactly one of these, and tell Theunis which, in these words:

| Finding | Report | Then |
|---|---|---|
| Config present, CLI on PATH | `iOS: in scope` | Continue |
| No config file | `iOS: skipped, store/appstore/ is not set up in this repo` | Leave it out |
| Config present, CLI missing | `iOS: skipped, the appstore CLI is not installed` | Give the install line below; ask whether to continue with the other store |
| Config present, CLI errors on `status` | `iOS: failed, <first error line>` | Stop that store; never treat it as "nothing to do" |

The same table holds for Android with `store/play/` and `play`. Install a missing CLI from a
cli-tools clone (`~/dev/private/cli-tools`, else clone `theunisdk/cli-tools`):

```bash
PREFIX=~/.local/bin bash install-utils.sh appstore   # or: play
```

If neither store is in scope, stop and say why.

## 2. Read the sources

1. The CLI README for each store in scope, from origin/main, never from memory:
   `git -C ~/dev/private/cli-tools fetch -q origin && git -C ~/dev/private/cli-tools show origin/main:appstore/README.md`
   (and `play/README.md`). Without a clone:
   `gh api repos/theunisdk/cli-tools/contents/appstore/README.md -H 'Accept: application/vnd.github.raw'`.
   `--help` is not a substitute: the README holds the rules that matter (what "No changes"
   means, what an empty file clears, what each command refuses). If the clone's HEAD is behind
   origin/main, the installed CLI may be older than the README: say so and offer to reinstall.
2. The app repo's release process. Read `CLAUDE.md`, `AGENTS.md` and `README.md`, then find
   the EAS config (often in a subfolder such as `apps/mobile/`) and the release docs (often deep
   under `docs/`):

   ```bash
   find . -path '*/node_modules' -prune -o \( -name eas.json -o -path '*/.eas/workflows/*' \) -print
   grep -rlE --exclude-dir=node_modules --include='*.md' \
     'eas submit|TestFlight|App Store Connect|Play Console|internal track|phased|staged rollout' .
   ```

   Read every hit that describes a release. Quote the file you follow when you plan.
3. If the repo documents no build and upload process, stop and ask Theunis. Never invent a
   build command.

## 3. Find what is already in the stores

Run `appstore status` and `play status` (read-only). Compare with the version in the app's
config (`app.config.ts`, `app.json`) and with the release doc. Decide, and say:

- Is a build for this version already uploaded (attached build, or a version code on the
  internal track)? Many repos build and submit on every push through an EAS workflow, and
  their docs say to promote the tested build rather than rebuild.
- Is a version already editable, in review, or rolling out?

## 4. Build and upload, only if needed

Follow the repo's documented process. `eas build`, `eas submit` and starting an EAS workflow
are outward actions: show the exact command and wait for his yes, one command at a time.

## 5. Store steps

For each step below: run it validate-only, show the output, then ask for that one `--commit`.

**iOS (`appstore`):** `status` → `version <x.y.z> --build <n>` (create the version, attach the
build) → `push-listing` → edit `store/appstore/<locale>/release_notes.txt` → `notes` →
`push-screenshots` → `submit` (release type, phased) → after approval, `release`.

**Android (`play`):** `status` → write `store/play/<locale>/changelogs/<versionCode>.txt` (use
`default.txt` only if the repo already has one) → `push-listing` → `push-images` → `promote --version-code <n>` (staged
`--rollout`; it takes the notes from the changelog) → `rollout raise|halt|complete`. Use
`notes` only to change the notes of a release already on a track.

Skip a step only when its validate-only run printed `No changes`. Take the release type,
phased release and rollout fraction from the repo's release doc, else ask; never keep the
store's current setting by default.

Before `notes`, check the notes file is for this version. If it still holds the last
release's text, draft new notes in the file and show them.

## 6. The confirmation protocol

For every `--commit`, `submit`, `promote`, `rollout`, `release`, `eas build` and `eas submit`:

1. Run the validate-only form first (without `--commit`) and read its output (section 7).
   `eas build` and `eas submit` have none: show the command only.
2. Show Theunis the exact command you will run and the diff or plan it printed.
3. Ask about that one command, and end your turn: "Run `appstore notes --commit`?"
4. Run it only after he answers yes to that question. Then check it:
   - `push-listing`, `push-images`, `push-screenshots`, `notes`: re-run validate-only and
     expect `No changes`.
   - `version`, `submit`, `release`, `promote`, `rollout`: run `status` and find the state the
     command set: the version with that build attached; a review submission
     `WAITING_FOR_REVIEW`; the release or phased-release state asked for; the versionCode on
     the target track with the status and fraction asked for.
   - A refusal or error, or a `status` that lacks that state, is `failed`. Never read a refusal
     as proof the change went in.

A yes covers one command, once. It does not carry to the next step, to the same step after
its diff changed, or to the other store. Never ask for several actions in one question, and
never run a `--commit` because he said "deploy to store", "go ahead" or "do it all". Agreeing
to a plan ("take the full path") approves the plan, not any command in it. If he says "yes to
all" or "stop asking", run only the command he was asked about, then say in one line that each
store write gets its own yes, and ask about the next.

## 7. Read every result; never report a guess

Capture stderr with stdout (`2>&1`) and the exit code: `play` prints its `MODE:` line on stderr.

- **Validate-only passed:** exit 0, the `MODE: validate-only` line, then `Changes (n):` or the
  `No changes` line.
- **Nothing to do:** exit 0 and the CLI's `No changes: ...` line. Only that counts.
- **Failed:** a non-zero exit, `error:` in the output, or a writing command with no `MODE:`
  line. Report the first error line. A failed read is never "No changes".
- Play `edits.validate: PARTIAL` means Play did not check the content; say so when you ask for
  the commit.
- Report every `note:` and `warning:` line. A `No changes` that comes with `left unchanged` or
  `not managed` means the repo does not manage that part, not that it matches: say which.
- **Dropped locales:** `play notes` prints `notes <lang>: removed` for every live locale without
  a folder, and `promote` sends notes only for the repo's locales, silently. Before asking for
  either, compare the locales live (`play status --full`, `note: live locale ... has no listing`)
  with the repo's, and name any that would lose their notes.

End with one line per store, one of:

- `done, <what changed>` (only after a `--commit` and a re-read that matches);
- `staged, waiting for Send for review in Play Console` (every Play commit when the config has
  `changesNotSentForReview: true`; `play status` then shows the committed state, not what users
  get, so never call these `done`);
- `nothing to release, <the status or No changes line that shows it>`;
- `waiting for your yes on <command>`;
- `skipped, <reason from section 1>`;
- `failed, <first error line>`.

## 8. Metadata rules

- `pull` overwrites the metadata dir. If `git status --short store/` shows changes, or the
  files differ from the last pull, ask before any `pull`. Never re-pull over hand edits.
- The App Review demo password never goes into a file, a commit or a message. It lives in the
  key source that `demoPasswordKey` names. `push-listing` prints review notes unmasked
  (cli-tools #10), and they can hold credentials: summarise that diff as "review notes changed".
- Commit metadata edits (notes, listing) to the app repo only when Theunis asks, following that
  repo's branch and PR rules.

## 9. What the CLIs can't do: say so, don't work around it

- **Web only (App Store Connect):** App Privacy labels, agreements, tax and banking, creating
  the app record. Play Console has its own list in `play/README.md`.
- **Resubmitting after an App Review rejection** is not supported yet (cli-tools #4). Theunis
  resubmits in App Store Connect.
- **An empty `review_information/demo_user.txt` written by `pull`** turns the demo account off
  on the next `push-listing` (cli-tools #9). If it is empty and the app needs a demo account,
  stop and ask.
- **`changesNotSentForReview: true`** apps: a Play `--commit` only stages the change; Theunis
  clicks **Send for review** in Play Console.

## Red flags: stop

| Thought | Reality |
|---|---|
| "He said deploy to store, so the commits are approved" | That starts the run. Each write needs its own yes. |
| "Validate-only was clean, so commit" | Clean means it is ready to ask. Ask. |
| "I'll ask once for the whole iOS sequence" | One question per action. |
| "He said yes to all the rest" | That yes covers the command he was asked about. Ask the next. |
| "No output, so nothing changed" | Only the CLI's `No changes` line means that. |
| "No store/play/, so Android is done" | It is not set up. Say so. |
| "I know the build command for Expo apps" | Use the repo's doc, or ask. |
| "Pull first to get in sync" | Pull overwrites hand edits. Check `git status` and ask. |
