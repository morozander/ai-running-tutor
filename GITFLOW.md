# Git Flow & Deployment Guide

This document outlines the **Trunk-Based Development** workflow and the automated deployment process for our monorepo.

## 1. Core Principles

Our workflow is based on a **Scaled Trunk-Based Development** model. The `main` branch is the heart of the project.

- **Feature Branches:** Used for all new development and bug fixes.
- **Continuous Integration:** Every PR triggers a full suite of automated tests and linters to ensure the monolith remains stable.
- **Trunk Stability:** `main` must always be in a deployable state.

---

## 2. Branching Strategy

| Branch Type    | Naming Convention                      | Base Branch | Target Branch |
| :------------- | :------------------------------------- | :---------- | :------------ |
| **Trunk**      | `main`                                 | -           | -             |
| **Feature/Fix** | `feat/short-name` or `fix/...`     | `main`      | `main`        |
| **Release**    | `release/vX.Y.Z`                       | `main`      | -             |

---

## 3. Development Lifecycle

### Step 1: Feature Development

Developers work on isolated feature branches. There is no strict time limit; the branch lives as long as the task requires.

```bash
git checkout main
git pull origin main
git checkout -b feat/your-feature-name
```

### Step 2: Automated Testing (Full CI)

Since our architecture is monolithic, every push (and every PR) runs the full `validate` workflow (`.github/workflows/validate.yml`). This ensures that changes in one part of the system don't accidentally break another.

- **Lint & format**: Biome (backend, frontend), Stylelint, `dart format` + `flutter analyze`, hadolint
- **Tests**: Jest (backend), Vitest (frontend), `flutter test`
- **Generated code is current**: `backend/schema.graphql`, frontend codegen, mobile ferry codegen
- **Security & hygiene**: gitleaks, Trivy, OSV scanner, checkov, license checks, knip (dead code; non-blocking)

Production builds (`nest build`, `vite build`) run in the deploy workflows, not in `validate`.

### Step 3: Pull Request & Merge

Once the task is complete:

1. Open a PR to `main`.
2. Pass the mandatory code review.
3. Merge the PR.

> **Dev Deployment:** Merging to `main` does **not** deploy yet. `deploy-dev` (and the per-PR preview, `pr-environment`) are manual (`workflow_dispatch`: **Actions → Run workflow**) until the dev AWS account exists; the automatic `push: main` trigger is commented out in `.github/workflows/deploy-dev.yml`.

---

## 4. Promotion to Staging & Production

We use a **"Promote-by-Push"** strategy to move code through the pipeline.

### Staging (Release Branches)

When a set of features in `main` is ready for QA/Staging:

1. Create a release branch:
   ```bash
   git checkout -b release/v1.1.0
   ```
2. Push it to the remote repository.

> **Staging Deployment:** Any push to a `release/*` branch automatically deploys to the **Staging** environment.

### Production (Git Tags)

When the code on Staging is verified and ready for real users:

1. Create a version tag from the release branch:
   ```bash
   git tag -a v1.1.0 -m "Product Release 1.1.0"
   ```
2. Push the tag to origin:
   ```bash
   git push origin v1.1.0
   ```

> **Production Deployment:** Pushing a tag triggers the final **Production** deployment.

---

## 5. Summary Table: Deployment Triggers

| Action             | Environment     | Trigger Type            |
| :----------------- | :-------------- | :---------------------- |
| Run `deploy-dev`   | **Development** | Manual (`workflow_dispatch`); automatic on merge to `main` once re-enabled |
| Push to `release/*`| **Staging**     | Automatic on Push       |
| Create Tag `v*.*.*`| **Production**  | Automatic on Tag Push   |

---

## 6. Deployment Logic: Branches/Tags → Environments (Mermaid)

```mermaid
flowchart LR
  subgraph triggers [Deployment triggers]
    mergeMain["Run deploy-dev (manual)"]
    pushRelease["Push to release/*"]
    pushTag["Push tag v*.*.*"]
  end

  subgraph envs [Environments]
    dev[Development]
    staging[Staging]
    prod[Production]
  end

  mergeMain -->|"deploy-dev"| dev
  pushRelease -->|"deploy-staging"| staging
  pushTag -->|"deploy-production"| prod
```

**Branch/tag → environment mapping:**

```mermaid
flowchart TB
  subgraph branches [Branches and tags]
    main["main (trunk)"]
    releaseBranch["release/vX.Y.Z"]
    tag["vX.Y.Z (tag)"]
  end

  subgraph pipelines [CI/CD pipeline]
    deployDev["deploy-dev → _deploy.yml\ninfra → dotenv → build/deploy-backend → build/deploy-frontend"]
    deployStaging["deploy-staging → _deploy.yml\n(same jobs, staging)"]
    deployProd["deploy-production → _deploy.yml\n(same jobs, production)"]
  end

  subgraph targets [Deployed to]
    envDev[Development]
    envStaging[Staging]
    envProd[Production]
  end

  main -->|"manual run (workflow_dispatch)"| deployDev
  deployDev --> envDev

  releaseBranch -->|"on push"| deployStaging
  deployStaging --> envStaging

  tag -->|"on tag push"| deployProd
  deployProd --> envProd
```

**End-to-end flow (feature → production):**

```mermaid
flowchart LR
  subgraph devFlow [Development]
    feat["feat/* or fix/*"]
    pr["PR + merge"]
    main["main"]
  end

  subgraph stagingFlow [Staging]
    release["release/v1.1.0"]
    pushRelease["Push branch"]
  end

  subgraph prodFlow [Production]
    tag["Tag v1.1.0"]
    pushTag["Push tag"]
  end

  feat --> pr --> main
  main -.->|"Deploy to Dev (manual for now)"| devEnv[Development env]

  main --> release
  release --> pushRelease
  pushRelease -->|"Deploy to Staging"| stagingEnv[Staging env]

  release --> tag
  tag --> pushTag
  pushTag -->|"Deploy to Production"| prodEnv[Production env]
```
