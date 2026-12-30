# Repository workflow

Use the single GitHub Copilot Agent Skill at `.github/skills/commit/SKILL.md` for
`/commit`. OpenCode's `/commit` command routes to the same skill through
`setup/COMMIT_COMMAND.md`; `opencode.json` points its skill discovery path at
`.github/skills`.

The audit must remain read-only and show paths/status only. Never display file
contents, diffs, remote URLs, credentials, or keylogger data. Ask exactly
“Commit these files?” after the complete report and wait for an explicit affirmative
answer. Never stage source files, amend commits, or force-push. Obtain explicit
approval before each later changelog write, changelog staging/commit, and push.

The changelog helper remains at
`setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`.
Do not modify it or read keylogger log contents. The report may state only whether
a log exists and must explicitly say its contents were not read.
