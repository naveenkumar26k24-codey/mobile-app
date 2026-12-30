---
name: commit
description: "Use when asked to run /commit or commit changes: perform a read-only audit followed by the user-confirmed progression workflow."
---

# Commit Progression Workflow

Use this single skill for `/commit` in GitHub Copilot Chat and for the existing
OpenCode `/commit` command. The audit is strictly read-only. Never stage, modify,
commit, or push anything during the audit. Never expose credentials, secret values,
file contents, diffs, remote URLs, or keylogger data.

## Read-only audit

Run the following steps in order. Report paths and PASS/MISSING status only; do not
print file contents.

### 1. List project files

List files (not directory contents) recursively under `Source-Code/`, `apk/`,
`assets/`, and `setup/`. Exclude any path under `.dart_tool/`, `build/`, or `.idea/`,
any `*.iml` file, and `android/local.properties`. Print relative paths only.

### 2. Check developer tools

Check whether `flutter`, `git`, `python` (or `py`), `adb`, and `opencode` are
available. Report each as `PASS` or `MISSING`; do not run setup, install, fetch,
login, or doctor commands. Also report OpenCode project configuration as `PASS` only
when `opencode.json` parses and its `skills` path includes `.github/skills` and its
`commands.commit` template exists. Otherwise report `MISSING`.

### 3. Verify required paths

Report `PASS` or `MISSING` for these paths:

- `Source-Code/`, `apk/`, `assets/`, and `setup/`
- `.github/skills/commit/SKILL.md`
- `setup/COMMIT_COMMAND.md`
- `setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`
- `opencode.json`

Also report whether root `CHANGELOG.md` exists. The existing helper can create it
when absent.

### 4. Check Git state

Report the current branch; whether an `origin` remote is configured (never show its
URL); and separate path-only lists for staged, unstaged, and untracked files. Use
read-only Git commands such as `git branch --show-current`,
`git remote`, `git diff --cached --name-only`, `git diff --name-only`, and
`git ls-files --others --exclude-standard`. Do not print a diff or inspect
credentials.

### 5. Present the audit and ask for confirmation

Display a complete, concise report containing the four sections above. Then ask
exactly:

**Commit these files?**

Wait for an explicit affirmative answer. If the user declines or does not clearly
confirm, stop without making changes. If no files are staged, explain that the user
must stage the intended files themselves; never stage them on the user's behalf.

## Confirmed progression workflow

Proceed only after confirmation to the audit prompt. Do not stage source files.
Before each subsequent write, staging, commit, or push, obtain explicit user approval
for that action. If the repository state changes after the audit, repeat the audit
and ask again.

1. Confirm there are staged files and that `CHANGELOG.md` has no pre-existing staged,
   unstaged, or untracked changes. If either condition fails, stop and ask the user
   to resolve it; do not reset or discard any state.
2. Ask for the primary commit message and wait. Commit only the files already staged
   by the user, using that message. Do not amend commits or force-push.
3. Before changing `CHANGELOG.md`, ask the user to approve generating the progression
   entry. Summarize the committed changes in 3–4 plain-English lines. Do not include
   secret values.
4. Determine only whether a `.log` file exists in
   `setup/keylogger/Windows/logs/`; do not open, read, parse, copy, or compare its
   contents. Prepare a 3–4 line Keylogger Report that states log presence or absence
   and explicitly says its contents were not read. If the directory is absent, report
   that status without creating it.
5. After approval to update the changelog, run the existing helper from the
   repository root without `--auto-commit` or `--auto-push`:

   ```powershell
   python setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py `
     --changelog CHANGELOG.md --from-git `
     --summary "<3-4 plain-English lines>" `
     --keylog-comparison "<3-4 privacy-safe lines>"
   ```

   Use `py -3` if `python` is unavailable but `py` passed the tool check. Do not
   modify the helper script. If it fails, report the error and stop.
6. Ask explicit approval to stage `CHANGELOG.md` and create the separate commit
   `docs(changelog): record progression for <primary-hash>`. Only after approval,
   stage that file alone and create the separate changelog commit.
7. Ask explicit approval to push the two commits to `origin`. Only after approval,
   push the current branch with `git push -u origin HEAD`. Never force-push.
8. Report completed hashes and push status. If the user declines any step, stop there
   and clearly report any already-completed commits or uncommitted changelog change.

The helper is deliberately invoked without its automatic commit/push flags. The
separate changelog commit and origin push remain available, but are never performed
without explicit approval.
