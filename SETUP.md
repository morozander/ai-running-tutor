# Monorepo setup guide

**Main setup doc for this repo.** How to set up and run the full stack (infrastructure, backend, frontend) locally and via GitHub Actions.

## Project overview

| Part | Tech | Purpose |
|------|------|--------|
| **iaac/** | Terragrunt + Terraform | AWS infra: VPC, RDS, Cognito, API Gateway, Lambda, S3, CloudFront, etc. |
| **backend/** | NestJS, MikroORM, GraphQL | API and Lambda functions (main + cron + Cognito triggers) |
| **frontend/** | React, Vite, Apollo, AWS Amplify | SPA; builds to S3, served via CloudFront |
| **mobile/** | Flutter, Riverpod, ferry (GraphQL), AWS Amplify | iOS / Android app |

**Pipeline (GitHub Actions):** the reusable `_deploy.yml` workflow runs the stages below; it is
called by `deploy-dev.yml`, `deploy-staging.yml` and `deploy-production.yml`.

- **infra** (Terragrunt apply; runs on every deploy — full apply on a fresh env, otherwise only `secrets-manager` + `cognito`, see `.github/scripts/iaac_apply.sh`).
- **dotenv** (reads Terragrunt outputs, writes `build.env` + Secrets Manager; uploaded as an artifact).
- **build-backend** (BuildKit → ECR).
- **deploy-backend** (Lambda update from ECR).
- **build-frontend** (Node build; consumes the `build.env` artifact).
- **deploy-frontend** (S3 sync + CloudFront invalidation).

Environments:

- **dev**: `deploy-dev.yml`. Currently manual-only (`workflow_dispatch`), as is `pr-environment.yml`, until the dev AWS account is provisioned.
- **staging**: branches `release/*` (`deploy-staging.yml`).
- **production**: tags `v*.*.*` (`deploy-production.yml`).

---

## Prerequisites

- **[mise](https://mise.jdx.dev)** — installs the pinned toolchain from `mise.toml` (`mise install`): Node 22.22, pnpm 9.15, Flutter, Terraform 1.14.5, Terragrunt 0.99.2, AWS CLI, lefthook, uv, jq. Then `mise run bootstrap` installs app deps and git hooks.
- **Docker** (local backend DB; CI uses BuildKit for backend image).
- CI uses `alpine/terragrunt:tf1.14.5` for IaC and GitHub secrets for AWS credentials.
- **Flutter** (pinned in `mise.toml`; `mise install`). Android SDK and/or Xcode to run on a device — check with `flutter doctor`.
- **GitHub** repository with Actions enabled and runners able to run container jobs (Docker/BuildKit) and the AWS CLI.

---

## GitHub Actions secrets

Configure under **Settings → Secrets and variables → Actions** (repository secrets), and per-environment
secrets under **Settings → Environments → {dev,staging,production}**. Required for the pipeline to run.

### Repository secrets (infrastructure, backend, frontend)

| Secret | Description |
|--------|-------------|
| `AWS_ACCESS_KEY_ID` | IAM user used by Terragrunt in CI (e.g. from `iaac/scripts/bootstrap.sh`) |
| `AWS_SECRET_ACCESS_KEY` | Corresponding secret key |
| `AWS_DEFAULT_REGION` | AWS region (e.g. `eu-central-1`) |
| `G_APPLICATION_ID` | Application id used in Terragrunt (`root.hcl`, ECR key, post_apply) |
| `G_AWS_PROFILE_SHARED` | Shared profile name written by `iaac_pre_apply.sh` (e.g. `<app>-shared`); used by Terragrunt env files |
| `G_AWS_REGION_DEFAULT` | Default region for Terragrunt state (e.g. `eu-central-1`) |
| `SSH_PRIVATE_KEY` | Private key (e.g. ED25519) for SSH in `iaac_pre_apply.sh` |

### Environment secrets (dev / staging / production)

| Secret | Description |
|--------|-------------|
| `ENV_AWS_ROLE_ARN` | Per-env IAM role ARN assumed by deploy jobs |
| `G_AWS_PROFILE` | Per-env AWS profile name written by `iaac_pre_apply.sh` |

Backend and frontend deploy jobs get ECR URL, Lambda names, S3 bucket, CloudFront ID, etc. from the **`build.env` artifact** produced by the `dotenv` job (from Terragrunt outputs and `iaac_post_apply.sh`). You do **not** set those as secrets.

Full list (and optional secrets like `SONAR_TOKEN`, `RENOVATE_TOKEN`, `SLACK_WEBHOOK_URL`) are in [iaac/docs/GITHUB_SECRETS.md](iaac/docs/GITHUB_SECRETS.md).

---

## Setup order (first-time / new environment)

1. **Bootstrap AWS and get CI credentials**  
   **Full Bootstrap procedure (recommended):** [docs/BOOTSTRAP.md](iaac/docs/BOOTSTRAP.md) — download repo, Git init, run `make`, `gh auth login`, modules-repo deploy key.  
   Alternatively see [iaac/docs/QUICKSTART.md](iaac/docs/QUICKSTART.md) and [iaac/docs/README.md](iaac/docs/README.md).  
   - Set `G_APPLICATION_ID`, `G_AWS_REGION_DEFAULT`, and (locally) `AWS_PROFILE`.  
   - Run `iaac/scripts/bootstrap.sh` (or `make` from repo root); it uploads the secrets to GitHub via `gh`.  
   - For **key rotation** later, run `iaac/scripts/rotate-credentials.sh` and update the two AWS keys in GitHub (see [iaac/docs/GITHUB_SECRETS.md](iaac/docs/GITHUB_SECRETS.md)).

2. **Configure GitHub secrets**  
   `bootstrap.sh` sets them automatically, or add all secrets from the tables above (and optional ones from `iaac/docs/GITHUB_SECRETS.md`).  

3. **Run infrastructure (so dotenv and app deploys can run)**  
   - Run **deploy-dev** from **Actions → Run workflow** (dev is manual until its AWS account exists).  
   - The deploy workflow runs the **infra** job first (every deploy).  
   - After it succeeds, the **dotenv** job produces the `build.env` artifact.

4. **Backend and frontend**  
   - The **build-backend** / **deploy-backend** jobs consume the `build.env` artifact from the **dotenv** job.  
   - The **build-frontend** / **deploy-frontend** jobs do the same.  
   Every deploy run then builds and deploys backend and frontend.  
   - **Migrations** are not run by the deploy: invoke the `<app>-migrations-<env>` Lambda after deploying a migration.

5. **Staging / production**  
   - Staging: push branch `release/*` → `deploy-staging.yml`.  
   - Production: push tag `v*.*.*` → `deploy-production.yml`.

---

## Pipeline behavior (reference)

- The **infra** job runs on every deploy (Terragrunt apply is idempotent; after the first full apply only `secrets-manager` + `cognito` are re-applied).
- The **dotenv** job runs on every deploy for the env and reads existing Terragrunt outputs.
- **build/deploy backend** and **build/deploy frontend** jobs **need** the `build.env` artifact from the **dotenv** job. If no infra has been applied yet, the first run may fail until **infra** + **dotenv** have succeeded once.

Stage order: **infra** → **dotenv** → **build-backend** → **deploy-backend** → **build-frontend** → **deploy-frontend**.

---

## Local development

### Backend

- Toolchain via `mise install` (Node 22.22, pnpm 9.15).  
- Copy `backend/.env.example` to `backend/.env`; for a host-run backend set `RDS_DATABASE_HOST=localhost` (the example uses the compose hostname `db`).  
- Start Postgres: `docker compose up -d db` (tests use `db-test` on port 5433: `docker compose up -d db-test`).  
- Run migrations: `mise run db-up` (= `pnpm run db:migrate:up` in `backend/`).  
- Start app: `mise run dev` (= `pnpm run start:dev`). Or run the whole stack in Docker: `docker compose up` (db, backend, frontend).  
- GraphQL: [http://localhost:3001/api/v1](http://localhost:3001/api/v1).  
- After changing resolvers/DTOs: `mise run codegen` (regenerates `backend/schema.graphql`, then the frontend and mobile clients).  
- See [backend/README.md](backend/README.md) for full commands and structure.

### Frontend

- Toolchain via `mise install` (Node 22.22, pnpm 9.15).  
- Copy `frontend/.env.example` to `frontend/.env` and set `VITE_*` (API URL, Cognito, etc.).  
- Install and run: `pnpm install`, `pnpm dev` ([http://localhost:3000](http://localhost:3000)).  
- See [frontend/README.md](frontend/README.md) for scripts and conventions.

### Local auth (cognito-local)

Email/password auth without AWS or a real user pool:

- `mise run cognito-up` — starts [cognito-local](https://github.com/jagregory/cognito-local) on port 9229 from the committed seed in `cognito-local/seed/` (pool, client and a test user; credentials in `frontend/.env.cognito-local`). It wipes and reseeds the emulator on every run. Its issuer is `http://localhost:9229/local_0RBa2N3u`.
- Frontend: `cp frontend/.env.cognito-local frontend/.env.local` (Vite loads it over `.env`). It sets `VITE_AUTH_FLOW_TYPE=USER_PASSWORD_AUTH` because cognito-local has no SRP; leave it unset everywhere else.
- Backend: run it on the host (the compose `backend` service can't reach the issuer at `localhost:9229`) with these values in `backend/.env`:

  ```
  RDS_DATABASE_HOST=localhost
  COGNITO_USER_POOL_ID=local_0RBa2N3u
  COGNITO_CLIENT_ID=2herzcktkafklwmwwcya48sus
  COGNITO_ISSUER=http://localhost:9229/local_0RBa2N3u
  ```

- Database: `mise run db-up`. No seeding is needed: an account's user row is created by its first `me` query.
- Confirmation codes are not emailed: read them from the emulator's logs (`docker compose logs cognito-local`).
- cognito-local can't resend a confirmation code (`ResendConfirmationCode` is unsupported), so "Send a new code" fails locally.
- cognito-local does not enforce the pool's password rules, so a weak password it accepts is still rejected by real Cognito.
- The phone app can't refresh a session against it (`GetTokensFromRefreshToken` is unsupported): once the id token expires, sign out and in again. It also reports a wrong password as `InvalidPasswordException`, which the phone shows as a generic failure.
- Google federation is not emulated; it stays UI-only locally.

### Mobile

- `mise install`, then `cd mobile && flutter pub get`.
- Copy `mobile/.env.example.json` to `mobile/.env.json`. As committed it targets the local stack above from the Android emulator, which reaches the host at `10.0.2.2` (iOS simulator: use `localhost`). Only debug builds may use plain HTTP.
- For a real user pool, set the API URL, pool id, client id and region, and leave `COGNITO_ENDPOINT` and `AUTH_FLOW_TYPE` empty (empty keeps SRP).
- Run: `flutter run --dart-define-from-file=.env.json`. After GraphQL changes: `mise run mobile:codegen`.

### Iaac (optional local Terragrunt)

- Set env: `G_APPLICATION_ID`, `G_AWS_PROFILE_SHARED`, `G_AWS_REGION_DEFAULT` (and `AWS_PROFILE` if needed).  
- From repo root: `cd iaac/terragrunt/dev/eu-central-1/<module>` then `mise exec -- terragrunt plan -lock=false` (apply is for humans/CI).  
- See [iaac/docs/README.md](iaac/docs/README.md) and [iaac/docs/QUICKSTART.md](iaac/docs/QUICKSTART.md).

---

## Troubleshooting

- **Backend/frontend jobs fail with missing env**: ensure the **dotenv** job ran and passed (and that **infra** for that env has run at least once so Terragrunt outputs exist).  
- **AWS/SSH errors in iaac**: check [iaac/docs/GITHUB_SECRETS.md](iaac/docs/GITHUB_SECRETS.md) and that `G_AWS_PROFILE_SHARED` is set and credentials are for the bootstrap IAM user.  
- **State / lock issues**: see [iaac/docs/README.md](iaac/docs/README.md) (e.g. `terragrunt force-unlock`).

---

## More detail

- **CI/CD pipeline**: [.github/workflows/](.github/workflows/)  
- **IaC**: [iaac/docs/README.md](iaac/docs/README.md), [iaac/docs/QUICKSTART.md](iaac/docs/QUICKSTART.md), [iaac/docs/GITHUB_SECRETS.md](iaac/docs/GITHUB_SECRETS.md)  
- **Backend**: [backend/README.md](backend/README.md)  
- **Frontend**: [frontend/README.md](frontend/README.md)
