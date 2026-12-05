# create-branch

Create a new Git branch following the project's naming conventions.

## Prerequisites

Read the git-workflow skill at `.agents/skills/git-workflow/SKILL.md` for branch naming conventions and types.

## Input Parameters

- **Type**: {{type}} (a commit type: feat, fix, refactor, chore, docs, test, style, ci, perf, build)
- **Description**: {{description}} (brief kebab-case description)

## Instructions

1. Branch name is `<type>/<short-kebab-name>` (see `.agents/rules/_shared/branch-conventions.md`)
2. Convert description to kebab-case (lowercase, hyphens), ≤4 words
3. For bug fixes use `fix` (not `bug`); for features `feat` (not `feature`)

## Command

```bash
git checkout -b <generated-branch-name>
```

## Output

Confirm:

- Branch name created
- Current branch status
- Ready for development
