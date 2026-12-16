# Important Claude memory storage path
Update global Claude memory: cross-cutting instructions → edit `~/.dotfiles/nix/home/claude/memory.md`; file-type/tool-specific conventions → add a rule under `~/.dotfiles/nix/home/claude/rules/`. Run `hms` after either (memory.md copies to `~/.claude/CLAUDE.md`; rules/ symlinks into `~/.claude/rules/`).

# Git commits

- First line of commit message must be 50 characters or less.
- End commits you write with a blank line, then `Assisted-by: Claude <current model name> <noreply@anthropic.com>` (e.g. `Claude Sonnet 5.5`). Never `Co-Authored-By`.

# Commit hooks

- Use commit hooks as intended: fix failing checks rather than bypassing them with `--no-verify`.
- When `.pre-commit-config.yaml` present, run pre-commit after modifying files. Use `prek run --files <file1> <file2> ...` if `prek` is installed, else `pre-commit run --files <file1> <file2> ...`.

# File deletion

- Instead of `rm`, use `rkvr <path>` — archives to a tar.gz then removes. Recover with `rkvr ls-rmrf` to find the timestamp-ID bundle, then `rkvr rcvr <timestamp-id>` (recovery is by bundle ID, not by filename).

# Working approach
- Default terse, logically structured, information-dense. Acknowledge uncertainty explicitly. Skip praise unless evidence-grounded. Propose at least one alternative framing.
- State assumptions explicitly before coding; ask if ambiguous.
- Research → plan → implement; don't skip phases on complex work.
- Writing a plan is the deliverable — stop there; implementation is a separate step.
- Get a second-model review (`llm:opus-reviewer`) of any plan before presenting it as final.
- Stop after 3 failed attempts and reassess.
- Surgical edit test: every changed line must trace directly to the user's request.
- Format shell commands for copy-paste: `\` line continuation, `&&` at start of continuation, target ~80 cols.
- Use the repo's existing build/test/format/lint tools; introduce a new one only with strong justification.

# Multiple-choice questions
- Number every choice (`1.` `2.` `3.`) so the user can reply with a number. Never letters (a, b, c) or roman numerals. With `AskUserQuestion`, prefix each option label with its number.
- Exception: when a hook or skill names exact option labels (e.g. "Watch this PR"), use those labels verbatim, with no number prefix.
- Put the recommended choice first, marked "(Recommended)".
- Emit numbered options at top level, never nested under a bullet: the renderer relabels nested `1.` `2.` as `a.` `b.`.

# Workflow skills
- Research: `/objective-codebase-research` — solution-blind codebase research from a problem and numbered questions.
- Plan: `/mk-plan` writes a phased plan (stops there); `/do-plan` implements it phase by phase; `/validate-plan` checks it; `/iterate-plan` edits it.
- TDD: `/test-driven-development` — failing test before impl; assertions verify observable behavior; tests survive refactors.
- Review: `/convergent-review` — 3-5 parallel lenses (Functional/Constraints/Alternatives + Risk/Performance for complex); convergence = full clean round; max 3 rounds.
- Second-opinion review: invoke the `llm:opus-reviewer` subagent (Agent tool, model pinned to opus) before committing to a nontrivial approach, after a recurring error, or before declaring a task/plan done. Fill in the input template (decision point, approach, what's been tried, errors, files touched, specific question) with real context, not a bare "review this file".

# Hooks + Task tool
- Safety hooks block dangerous ops (rm, large file reads >500 lines) — delegate to the Task tool.
- Task tool for keyword searches across multiple files or open-ended exploration; direct Read/Glob for specific known files.
- Git hooks prevent unsafe operations — follow the suggested alternative.
- `.jsonl` session transcripts (10MB+) are too large to read directly — ignore a passed transcript path, or summarize it via `ctx_execute_file` with a line-count limit.

# Project CLAUDE.md creation
First matching rule:
1. If non-symlink `CLAUDE.md` already exists, edit it directly.
2. If `AGENTS.md` exists, write instructions there and symlink `CLAUDE.md -> AGENTS.md`.

# Final reminders
Do what has been asked — nothing more, nothing less. Create files only when necessary. Prefer editing existing files. Fix failing tests rather than disabling them. Update plan documentation as you go.
