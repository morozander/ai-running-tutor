---
name: iaac-aws-credentials
description: AWS credentials — humans authenticate (Identity Center SSO), agents consume named profiles; probe-then-branch before AWS-touching commands; failure classification
globs: ["iaac/**/*", "mise.toml"]
alwaysApply: false
applies_to: [cursor, claude]
priority: high
---

# AWS Credentials

## The model: humans authenticate, agents consume

Credentials reach every AWS-touching command through a **named profile** (`AWS_PROFILE`) — never inline keys.

- **Humans** authenticate: via the IAM Identity Center access portal / `aws sso login --profile <p>`. The short-lived cached token does the rest — WHEN the profile is SSO-backed (signal: `sso_session` / `sso_start_url` in `~/.aws/config`), only a human browser step can create or refresh it.
- **Agents** consume: run commands against profiles that already have a live session. An agent never creates, refreshes, persists, or substitutes credentials.
- **CI** (legacy path — THIS repo): `AWS_ACCESS_KEY_ID`/`AWS_SECRET_ACCESS_KEY` GitHub Actions secrets written via `aws configure set`, then a per-env assume-role (`.github/scripts/iaac_pre_apply.sh` → `aws-assume-env-role.sh`). GitHub OIDC federation is the successor — a CI-side decision; not something an agent migrates mid-ticket.

## Two profiles, not one — probe BOTH (THIS repo)

This repo has a **dual-profile surface**: the Terraform **state backend** authenticates with `G_AWS_PROFILE_SHARED` (`iaac/terragrunt/root.hcl` → `remote_state.config.profile`), while the **provider** uses the per-env `G_AWS_PROFILE` (dev/staging/production `environment.hcl` → `aws_profile`; the `shared` env's provider ALSO uses `G_AWS_PROFILE_SHARED`). An expired SSO session on the *shared* profile passes a probe of the *env* profile, then fails at `terragrunt init` with a different error shape.

The generic signal for *which* profiles to probe: **backend config + provider config** — every distinct profile the operation will touch.

## Probe before you plan

Before the first AWS-touching command of a task, probe identity **ONCE per distinct profile** and branch on the result:

```bash
aws sts get-caller-identity --profile "$G_AWS_PROFILE"          # provider / env account
aws sts get-caller-identity --profile "$G_AWS_PROFILE_SHARED"   # state backend (THIS repo)
```

- **Succeeds** → proceed; record the account id — it confirms which account/env you are actually pointed at.
- **Profile not found** (signal looks like: `The config profile (<p>) could not be found`) → onboarding gap → `human_blocker`: "profile `<p>` is not configured — run `aws configure sso` and name the profile `<p>`" (there is no SSO onboarding doc yet; `iaac/docs/BOOTSTRAP.md` describes the legacy IAM-user path, not this).
- **Expired/missing SSO session** (signals look like: `Error loading SSO Token`, `SSOProviderInvalidToken`, `token has expired` — exact strings vary across CLI versions) → `human_blocker` with the **exact** remediation: "SSO session expired — run `aws sso login --profile <p>`, then re-verify". Do **NOT** retry — the token cannot refresh without a human browser step.
- **Identity succeeds but a later command gets AccessDenied** → authorization gap → `human_blocker` naming the denied action + resource.

The discriminator: an identity-call failure is about **WHO you are** (login problem — the dev fixes it); a command-stage AccessDenied is about **WHAT you may do** (IAM problem — the platform team fixes it).

## Never

- ❌ Run `aws sso login` or `aws configure` yourself — login is a human browser/device step; configure writes credentials.
- ❌ Create or persist long-lived keys — no IAM users, no `~/.aws/credentials` edits, no `AWS_ACCESS_KEY_ID` written into files, env scripts, state, or reports.
- ❌ Read or copy `~/.aws/sso/cache` tokens anywhere.
- ❌ Retry-loop around an expired session — classify `blocked`, surface the remediation, stop.
- ❌ Substitute a different profile (e.g. production) because the env's declared profile is broken.

## Classifying failures

WHEN the error text concerns credentials / tokens / profiles / AccessDenied / missing required env (`G_APPLICATION_ID`, `G_AWS_PROFILE`, `G_AWS_PROFILE_SHARED`, `G_AWS_REGION_DEFAULT`) → severity `blocked` (human_blocker) with the exact remediation command. WHEN it's HCL syntax / a module reference → `fixable`. The discriminating question: **would ANY code edit change the outcome?** No → blocked.

Env-var reality (THIS repo): `iaac/terragrunt/root.hcl` reads these with `get_env()` and **no fallback**, but the root `mise.toml` `[env]` block supplies defaults (`g-monorepo` / `eu-central-1`) and the per-env `mise.toml` defaults `G_AWS_PROFILE` (e.g. `g-monorepo-dev` in `iaac/terragrunt/dev/mise.toml`). Outside an active mise environment (CI, bare shells) they must be exported explicitly.

## Scope: wider than iaac/**

The repo-root `mise.toml` exports a default `AWS_PROFILE` (= `G_AWS_PROFILE_SHARED`, default `g-monorepo`) into **every shell in the repo** — so any ad-hoc `aws` CLI call in any flow step silently targets the shared account, and an expired shared session breaks non-IaC steps too. Agents must not run `aws` CLI calls outside the probe + plan discipline above.

See [terragrunt.md](./terragrunt.md) for the apply boundary (agents: validate + plan only) and plan-reading heuristics.
