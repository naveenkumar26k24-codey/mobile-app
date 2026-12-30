Run the single repository commit skill at `.github/skills/commit/SKILL.md` and follow it
exactly. Start with its read-only audit, print the complete report, and ask exactly
“Commit these files?”. Do not modify, stage, commit, or push anything without explicit
user approval for that action. The existing changelog helper remains at
`setup/.agents/skills/commit-progression-changelog-builder/scripts/update_changelog.py`.
