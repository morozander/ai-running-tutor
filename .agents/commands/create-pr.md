# create-pr

Create a GitHub Pull Request with a concise, file-specific description.

## Prerequisites

Read the git-workflow skill at `.agents/skills/git-workflow/SKILL.md` for PR title format and description conventions.

## Instructions

1. **Find the issue file (if any)** under `.scratch/<feature>/issues/` that this branch implements.

2. **Analyze all changes on the branch:**

   ```bash
   git log main..HEAD --oneline
   git diff main...HEAD --stat
   ```

3. **Create the PR:**
   - Determine the type (fix, feat, refactor, etc.) and scope (package or domain)
   - Write concise, file-specific bullet points

4. **Run build check before pushing** (for each package the branch touches):

   ```bash
   pnpm -C backend build
   pnpm -C frontend build
   (cd mobile && flutter analyze)
   ```

5. **Push and create PR using gh CLI:**

   ```bash
   git push -u origin HEAD
   gh pr create --title "<type>(<scope>): <description>" --body "$(cat <<'EOF'
   ## What was done

   - <bullet points>
   EOF
   )"
   ```

## Output

1. **PR title** in the exact format
2. **PR description** with concise bullet points
3. **Ready-to-run command** to create the PR
4. **PR URL** after creation

## Notes

- Always push the branch before creating the PR
- If branch is already pushed, skip the push step
- Keep the description scannable — reviewers should understand changes in 10 seconds
