## Frontend (React SPA)

### Requirements

- [mise](https://mise.jdx.dev) at the repo root: `mise install` pins Node 22.22 (also in [.nvmrc](./.nvmrc)) and pnpm 9.15
- `pnpm` as package manager

### Code Quality & Linting

- **Biome** - JavaScript/TypeScript linting and formatting
- **Stylelint** - CSS linting with Tailwind CSS 4.0 support
### Git hooks

Lefthook, installed by `mise run bootstrap`. Frontend jobs live in [lefthook.yml](./lefthook.yml) and are wired up by the root `lefthook.yml`:
- `pre-commit` – Biome and Stylelint on staged files (auto-fix), `tsc -b`
- `pre-push` – Vitest
- `commit-msg` (repo-wide, root `lefthook.yml`) – [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0)

### Getting started

1. From the repo root: `mise install && mise run bootstrap` (deps + git hooks)
2. Create `.env` file (see [.env.example](./.env.example)); for local Cognito see the cognito-local section in the root [SETUP.md](../SETUP.md)
3. `pnpm dev` → [http://localhost:3000](http://localhost:3000)

### Available scripts

- `pnpm dev` – start dev server (port 3000)
- `pnpm build` – build for production
- `pnpm preview` – preview the build locally
- `pnpm test` – run tests once
- `pnpm test:watch` – run tests in watch mode
- `pnpm lint` – check all code (Biome + Stylelint)
- `pnpm lint:fix` – fix all code issues
- `pnpm format` – format code with Biome
- `pnpm lint:css` – check CSS only
- `pnpm lint:css:fix` – fix CSS issues only
- `pnpm codegen` – regenerate GraphQL types from `../backend/schema.graphql`

### Main libraries

- [Vite](https://vitejs.dev)
- [Shadcn](https://ui.shadcn.com) + [Tailwind](https://tailwindcss.com)
- [Sonner](https://sonner.emilkowal.ski)
- [React Router](https://reactrouter.com)
- [Apollo Client](https://www.apollographql.com/docs/react) + [GraphQL Codegen](https://the-guild.dev/graphql/codegen)
- [AWS Amplify](https://docs.amplify.aws) (Cognito auth)
- [Zod](https://zod.dev)
- [React Hook Form](https://react-hook-form.com)
- [Vitest](https://vitest.dev)
- [React Testing Library](https://testing-library.com)
- [React PDF](https://react-pdf.org)
- [Motion](https://motion.dev)

### Code Style Guidelines

TypeScript type conventions are documented in [`.agents/rules/_shared/typescript.md`](../.agents/rules/_shared/typescript.md):

- ✅ `type` instead of `interface` (except declaration merging / class contracts)
- ✅ No `any`; `import type` for type-only imports
- ✅ Sort properties by name length (shortest → longest); handler functions go last

See the rule file for detailed examples and best practices.


### Commit Message Format (Conventional Commits)

This project follows the [Conventional Commits v1.0.0](https://www.conventionalcommits.org/en/v1.0.0/) specification.

#### Structure:
```
<type>[optional scope]: <description>

[optional body]

[optional footer(s)]
```

#### Required Elements:

**Type** (REQUIRED):
- `feat` – A new feature (correlates with MINOR in SemVer)
- `fix` – A bug fix (correlates with PATCH in SemVer)
- `docs` – Documentation only changes
- `style` – Code style changes (formatting, missing semi-colons, etc; not CSS)
- `refactor` – Code change that neither fixes a bug nor adds a feature
- `perf` – Performance improvements
- `test` – Adding missing tests or correcting existing tests
- `build` – Changes that affect the build system or external dependencies
- `ci` – Changes to CI configuration files and scripts
- `chore` – Other changes that don't modify src or test files
- `revert` – Reverts a previous commit

**Scope** (OPTIONAL): A noun describing a section of the codebase, e.g., `(api)`, `(components)`, `(auth)`

**Description** (REQUIRED): A short summary in present tense. Not capitalized. No period at the end.

**Body** (OPTIONAL): Additional contextual information about the changes.

**Footer** (OPTIONAL): Information about breaking changes and reference issues.

#### Breaking Changes:

Use `BREAKING CHANGE:` in the footer or add `!` after the type/scope:

```bash
feat!: send email to customer when product is shipped
```

or

```bash
feat: allow provided config object to extend other configs

BREAKING CHANGE: `extends` key in config file is now used for extending other config files
```

### ✅ Good Commit Examples:

**Simple commits:**
```bash
git commit -m "feat: add Stylelint for CSS linting"
git commit -m "fix: add alt text to Loader image"
git commit -m "docs: update README with new scripts"
```

**With scope:**
```bash
git commit -m "feat(auth): add OAuth2 authentication"
git commit -m "fix(api): resolve timeout issue in user endpoint"
git commit -m "refactor(components): convert functions to const"
```

**With breaking change:**
```bash
git commit -m "feat!: drop support for Node 16"
```

**With body and footer:**
```bash
git commit -m "fix: prevent racing of requests

Introduce a request id and a reference to latest request.
Dismiss incoming responses other than from latest request.

Refs: #123"
```

### ❌ Bad Commit Examples:

```bash
git commit -m "ini"                    # ❌ No type, unclear subject
git commit -m "update"                 # ❌ No type
git commit -m "feat"                   # ❌ No subject/description
git commit -m "Feat: new feature"      # ❌ Type should be lowercase
git commit -m "feat: New feature."     # ❌ Description should not be capitalized or end with period
```

### Commit Message Rules:
- Header (first line) max length: 100 characters
- Type must be lowercase
- Description must not be empty
- Description should use imperative, present tense: "change" not "changed" nor "changes"
- Description should not be capitalized
- Description should not end with a period


### CI pipeline

The monorepo pipeline builds and deploys the frontend in stages **build-frontend** and **deploy-frontend**. Build uses `pnpm install`, `pnpm run codegen` (from the committed `backend/schema.graphql`) and `pnpm run build`; `VITE_*` env vars come from the `build.env` artifact of the `dotenv` job. Deploy runs `aws s3 sync` and CloudFront invalidation. **Environments:** dev = manual `deploy-dev` run (for now), staging = branch `release/**`, production = tag `v*.*.*`. See root [SETUP.md](../SETUP.md) and [.github/workflows/](../.github/workflows/) for the full pipeline.