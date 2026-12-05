---
name: git-workflow
description: "Git workflow conventions for branches, commits, and PRs. Use when creating branches, generating commit messages, creating pull requests, or any Git operation that needs to follow project conventions. Covers conventional commits, branch naming, PR formatting, issue references, and pre-push build checks."
---

# Git Workflow

Conventions for Git operations in this project.

The canonical rules are [commit-conventions.md](../../rules/_shared/commit-conventions.md) and [branch-conventions.md](../../rules/_shared/branch-conventions.md); this skill applies them. Issues live as local markdown under `.scratch/<feature>/issues/` (see `docs/agents/issue-tracker.md`).

For complete examples of commits, PRs, and branches, see [examples.md](references/examples.md).

## CRITICAL: Commit & Push Policy

- **NEVER commit or push unless the user EXPLICITLY and DIRECTLY asks for it**
- **ONE commit or push per explicit request** — do not batch, retry, or repeat
- After making code changes, WAIT for the user to say "commit" or "push"
- This applies in ALL scenarios: bug fixes, PR review comments, feature work, refactors
- If a commit fails (e.g., pre-commit hook), fix the issue and WAIT for the user to ask again
- NEVER auto-commit as part of completing a task

## Conventional Commit Types

| Type       | Use for                            |
| ---------- | ---------------------------------- |
| `feat`     | New feature                        |
| `fix`      | Bug fix                            |
| `docs`     | Documentation only                 |
| `style`    | Formatting, semicolons, etc.       |
| `refactor` | No feature/fix, code restructuring |
| `perf`     | Performance improvements           |
| `test`     | Adding or updating tests           |
| `chore`    | Maintenance, dependencies          |
| `ci`       | CI/CD changes                      |
| `build`    | Build system changes               |

## Message Format

All commits, PR titles, and related messages use:

```
<type>(<scope>): <short description>
```

- Scope: the package or domain (`backend`, `frontend`, `mobile`, `iaac`, `auth`, …); optional but encouraged
- Description: imperative mood, lowercase, under 72 chars, no trailing period
- Body (optional) explains the **why**
- Trailer `Refs: .scratch/<feature>/issues/NN-slug.md` when the work implements an issue file

Examples:

- `feat(backend): add stop-sequence mutation`
- `fix(frontend): correct token refresh race`
- `refactor(mobile): extract auth link into core`

The root `lefthook.yml` `commit-msg` hook rejects messages that don't match.

## Branch Naming

Pattern: `<type>/<short-kebab-name>` — types are the commit types above (`feat`, `fix`, `refactor`, `chore`, `docs`, `test`, `style`, `ci`, `perf`, `build`); short name is kebab-case, ≤4 words.

Examples:

- `feat/stop-sequence-button`
- `fix/token-refresh-race`
- `docs/update-setup`

## Issue Reference

If the work implements an issue file, find it under `.scratch/<feature>/issues/` (the branch name or the user usually points at it) and add the `Refs:` trailer. If none applies, omit it — don't invent one.

## PR Description Format

Every PR description follows this structure. Sections marked _(conditional)_ are only included when applicable.

```markdown
## What was done

- <Action verb> <specific change> in `<filename>`
- <Action verb> <specific change>

**Logic:** +<src_ins> −<src_del> | **Tests:** +<test_ins> −<test_del>

**Why `<approach>` over alternatives:** _(optional — only if complex, ASK the user first)_

- **<Alternative 1>** — why it doesn't work or was rejected
- **<Alternative 2>** — why it doesn't work or was rejected
- **<Chosen approach>** — why this was selected, how it works

## Tests _(conditional — only if PR includes test changes)_

`<TestFile.test.jsx>` (N tests):

- <What the tests cover>
- <Key scenarios tested>

`<AnotherTestFile.test.js>` (N tests):

- <What the tests cover>

## Refs _(conditional — only if an issue file applies)_

.scratch/<feature>/issues/NN-slug.md
```

### Section Rules

**What was done:**

- Be file-specific — mention actual file/component names
- Start with action verbs: Added, Removed, Fixed, Updated, Refactored, Created
- One change per bullet, max 5-7 bullets
- Use backticks for file names and code references

**Why (alternatives) section:**

- Include ONLY when the PR involves a non-trivial design decision
- Before writing this section, **ASK the user** whether they want to document alternatives and the reasoning
- List rejected approaches with short explanations of why they don't apply
- End with the chosen approach and its benefits
- Use bold for approach names, em-dash for explanations

**Tests section:**

- Include when the PR adds or modifies test files
- List each test file with the number of tests in parentheses
- Under each file, summarize what's tested (not individual test names)

**Refs section:**

- Include the issue file path when the branch implements one; omit the section otherwise

### Change Stats

When creating the PR, compute line-level change stats split by source vs test code:

```bash
# Total stats
git diff main...HEAD --stat | tail -1

# Test file stats (*.test.* and *.spec.*)
git diff main...HEAD -- '*.test.*' '*.spec.*' --stat | tail -1

# Source = total minus test
```

Include a summary line after "What was done" bullets:

```markdown
**Logic:** +280 −78 | **Tests:** +67 −11
```

- **Logic** = lines changed in non-test files (features, fixes, refactors)
- **Tests** = lines changed in `*.test.*` and `*.spec.*` files
- If no test files changed, show only Logic: `**Logic:** +347 −89`

## GitHub Operations

- Use the `gh` CLI for GitHub operations (creating PRs, listing PRs, adding comments, etc.)

## Push Policy

- **NEVER push changes unless the user explicitly asks to push**
- Before pushing, always ask the user for confirmation first
- If the user asks to push, build the packages you touched first to catch errors (the `pre-push` hook runs their tests):

```bash
pnpm -C backend build     # if backend/ changed
pnpm -C frontend build    # if frontend/ changed
(cd mobile && flutter analyze)   # if mobile/ changed
```

Only push if the build succeeds. The IDE may not show all errors.
