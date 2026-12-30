# Project Template Setup

This folder contains repository setup instructions, the changelog helper, and
keylogger source/tooling.

## Repository folders

| Path | Purpose |
|---|---|
| `.github/skills/commit/` | The single active GitHub Copilot Agent Skill for `/commit`. |
| `setup/` | OpenCode routing, repository instructions, changelog helper, and keylogger tooling. |
| `Source-Code/` | Flutter application source. Run Flutter commands from this folder. |
| `assets/` | Screenshots and other repository documentation assets. |
| `apk/` | Release APK destination. Generated APKs should not be hand-edited. |

## The `/commit` workflow

GitHub Copilot Chat and OpenCode share the skill at
`.github/skills/commit/SKILL.md`. In Copilot Chat's Agent mode, invoke `/commit`.
OpenCode routes its `/commit` command to the same skill through
`setup/COMMIT_COMMAND.md`.

The workflow first prints a read-only audit: project file paths, tool/configuration
availability, required paths, and Git state. It then asks exactly
“Commit these files?”. It never stages source files or changes anything during the
audit. Explicit approval is required before each subsequent changelog write,
changelog stage/commit, and push.

The existing helper is kept at
`setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`.
It creates the progression entry and supports the separate changelog commit and
push workflow. Invoke it without `--auto-commit` or `--auto-push`; those steps need
separate user approval.

The Keylogger Report is limited to whether a log file exists. Log contents are never
read, copied, parsed, or shown.

## OpenCode configuration

The root `opencode.json` discovers skills from `.github/skills`, loads
`setup/AGENTS.md`, and defines `/commit` using `setup/COMMIT_COMMAND.md`.
