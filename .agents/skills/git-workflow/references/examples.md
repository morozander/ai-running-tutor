# Git Workflow Examples

Complete examples for commits, PRs, and branches.

## Commit Messages

### Single feature

```
feat(frontend): add user team management form
```

### Bug fix

```
fix(frontend): clear error message on modal close
```

### Refactor with context

```
refactor(frontend): extract filtering logic to useFilteredCases hook
```

### Multiple files changed, single concern

```
feat(frontend): add empty state for case list
```

Not:

```
feat(frontend): add empty state component, update styles, add api call
```

### Test addition

```
test: add unit tests for case validation helpers
```

### Chore / dependencies

```
chore: upgrade @mui/material to v7.4
```

### What NOT to do

```
# BAD: multi-line with bullet points
feat(frontend): add team management

- Added TeamForm component
- Updated TeamPage component
- Added new constants

# BAD: past tense
feat(frontend): added team management

# BAD: trailing period
feat(frontend): add team management.

# BAD: too vague
fix(frontend): fix bug
```

---

## Pull Request Descriptions

### Feature PR (simple)

**Title:** `feat(frontend): add user team management form`

```markdown
## What was done

- Added `AddNewUserForm` component with role and permission fields in `features/team/components/`
- Updated `TeamPage.tsx` to integrate user creation flow
- Added user validation schema in `AddNewUserForm.schema.ts`
- Created `useAddNewUser` mutation hook in `features/team/api/`

**Logic:** +127 −12

## Refs

.scratch/team/issues/01-add-user-form.md
```

### Feature PR with tests

**Title:** `feat(frontend): add empty state for case list`

```markdown
## What was done

- Added `EmptyScreen` component with illustration and CTA button
- Updated `Cases.tsx` to render `EmptyScreen` when no cases match filter
- Added empty state styling

**Logic:** +135 −8 | **Tests:** +68 −0

## Tests

`EmptyScreen.test.tsx` (4 tests):

- Renders empty message and CTA button
- Navigates to create page on CTA click

`Cases.test.tsx` (2 tests):

- Shows empty state when cases array is empty
- Shows empty state when filter matches no cases

## Refs

.scratch/team/issues/01-add-user-form.md
```

### Feature PR with design rationale

**Title:** `feat(frontend): add AI evidence analysis for cases`

```markdown
## What was done

- Added `AnalyzeButton` component in `features/cases/components/AnalyzeButton/`
- Created `useAnalyzeEvidence` mutation hook for GraphQL endpoint
- Updated `CaseDetailsEvidenceItemsPage` to include analysis UI
- Added analysis result display component

**Logic:** +189 −14

**Why GraphQL mutation over REST endpoint:**

- **REST endpoint** — would bypass Apollo cache and require manual cache updates
- **Serverless function** — adds deployment complexity for a simple operation
- **GraphQL mutation** — integrates with existing Apollo cache, reuses auth middleware, consistent with project patterns

## Refs

.scratch/team/issues/01-add-user-form.md
```

### Bug fix PR

**Title:** `fix(frontend): clear error message on modal close`

```markdown
## What was done

- Fixed error state not resetting when form dialog closes in `CreateCasePage.tsx`
- Removed redundant useEffect causing re-renders in `CaseDetailsPage.tsx`

**Logic:** +6 −11

## Refs

.scratch/team/issues/01-add-user-form.md
```

### Refactor PR

**Title:** `refactor: simplify cases API layer`

```markdown
## What was done

- Extracted shared query config to `api/graphql/client/client.ts`
- Simplified error handling in `errorLink.ts`
- Removed unused helper functions from `utils/misc.ts`

**Logic:** +45 −89
```

### What NOT to do in PR descriptions

```markdown
# BAD: too vague

## What was done

- Updated components
- Fixed some bugs

# BAD: obvious/filler bullets

## What was done

- Updated imports
- Fixed linting errors
- Ran prettier

# BAD: more than 7 bullets

## What was done

- Changed line 42 in CaseCard.tsx
- Changed line 55 in CaseCard.tsx
- Changed line 12 in ContactItem.tsx
- ...etc

# BAD: including alternatives without asking the user

## What was done

- Added caching layer
  **Why Redis over in-memory cache:**
- ...
  (should have asked the user if they want this section)
```

---

## Branch Names

Pattern `<type>/<short-kebab-name>` (≤4 words):

```
feat/user-team-management
feat/case-list-empty-state
fix/modal-error-clear
docs/update-readme
chore/upgrade-dependencies
refactor/simplify-api-layer
```

---

## Complete Workflow Example

Branch: `feat/user-team-management`

**Commits on the branch:**

```
feat(frontend): add AddNewUserForm component
feat(frontend): integrate form with team page
feat(frontend): add user role validation schema

Refs: .scratch/team/issues/01-add-user-form.md
```

**PR:**

Title: `feat(frontend): add user team management form`

```markdown
## What was done

- Added `AddNewUserForm` component with role and permission fields
- Updated `TeamPage.tsx` to integrate user creation flow
- Added Zod validation schema in `AddNewUserForm.schema.ts`
- Created `useAddNewUser` mutation hook

**Logic:** +127 −12

## Refs

.scratch/team/issues/01-add-user-form.md
```
