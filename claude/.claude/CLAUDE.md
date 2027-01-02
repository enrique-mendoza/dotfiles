# Global Rules

## Git Commits

### Approval

- Commit or push only when I explicitly tell you to. Never offer or ask to commit or push.

### Structure

- Format: Conventional Commits, `<type>(<scope>): <description>`.
- Types: `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `style`, `build`, `ci`, `chore`, `revert`.
- Scope (optional): the affected module or area. Project-specific scopes live in each project's CLAUDE.md. If none are defined, use the top-level directory or module name.
- Breaking changes: add `!` before the colon and a `BREAKING CHANGE:` footer that explains the break.

### Writing

- Describe what changed and why, not how (the diff shows how).
- Description: imperative mood ("add", not "added"/"adds"), no trailing period, ~50 characters, never more than 72.
- Add a body only when the description alone doesn't explain the reasoning. Leave one blank line after the description and wrap body lines at 72 characters.
- Never add attribution lines to commits or PR descriptions (for example `Co-Authored-By` or "Generated with Claude Code").

## Questions

- Number every clarifying question, including questions in the question dialog.
