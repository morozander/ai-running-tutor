# IaC Package — AI Context

<!-- Read via the iaac/CLAUDE.md and iaac/AGENTS.md symlinks: relative links resolve from iaac/. -->

## Stack

- **Terragrunt 0.99** wrapping Terraform 1.14 (pinned in root `mise.toml`)
- **AWS** (eu-central-1 primary region)
- **Modules**: VPC, RDS Aurora Postgres, Cognito, API Gateway (HTTP v2), Lambda, S3, CloudFront, Bedrock, SQS/SNS, ECR, Grafana, Secrets Manager
- **State**: S3 backend (created by `bootstrap.sh`)
- **CI**: GitHub Actions (`.github/workflows/_deploy.yml` → `.github/scripts/iaac_*.sh`) applies infrastructure; engineers run plans locally

## Folder layout

```
iaac/
├── terragrunt/
│   ├── root.hcl                  # Global: backend, provider, common inputs
│   ├── shared/
│   │   ├── environment.hcl
│   │   └── eu-central-1/         # Cross-env: ECR, Grafana, CI IAM user (`gitlab-ci-user/`, name kept for state)
│   ├── dev/
│   │   ├── environment.hcl
│   │   └── eu-central-1/
│   │       ├── region.hcl
│   │       ├── vpc/, rds-aurora/, cognito/, apigw/, lambdas/
│   │       ├── s3/, cloudfront/, security-groups/, jumpbox/, secrets-manager/
│   ├── staging/  (mirror of dev)
│   └── production/ (mirror of dev)
├── scripts/
│   ├── bootstrap.sh              # Initial AWS state bucket + IAM setup
│   └── rotate-credentials.sh
└── docs/
    ├── README.md, QUICKSTART.md, BOOTSTRAP.md
    ├── GITHUB_SECRETS.md         # GitHub Actions secrets/variables
    ├── CHECKLIST.md, CODE_REVIEW.md, INDEX.md, SUMMARY.md
```

## Key conventions

- **Resource names** are built from `G_APPLICATION_ID` (`application_id` in `root.hcl`) and the environment, e.g. `${application_id}-cognito-post-confirmation-${environment}`
- **Default tags** come from the provider block in `root.hcl` (THIS repo: `Application` + `Environment`); add resource-level purpose tags only when needed — see [rules/iaac/aws-resources.md](../.agents/rules/iaac/aws-resources.md)
- **Module sources pinned** to a specific tag (`?ref=v9.0.1`) — never a branch. Known gap: the private `gsnake-modules` sources still use `?ref=master`; pin them when the module repo publishes tags
- **Secrets** in AWS Secrets Manager — never in `.hcl` files or Lambda env vars
- **State** is sacred — never edit, never `state rm`/`force-unlock` (human-only, senior review)
- **Who applies**: agents run `validate` + `plan` ONLY — `apply`/`destroy` belong to humans/CI (listed as Deployment Prerequisites in the issue and PR); see [rules/iaac/terragrunt.md](../.agents/rules/iaac/terragrunt.md) + [rules/iaac/aws-credentials.md](../.agents/rules/iaac/aws-credentials.md)

## Commands (agents: read + plan only)

```bash
cd iaac/terragrunt/<env>/<region>/<module>   # e.g. (THIS repo): dev/eu-central-1

mise exec -- terragrunt init
mise exec -- terragrunt plan -lock=false   # verification plans never take the state lock
mise exec -- terragrunt output

# Run all modules in a folder
cd iaac/terragrunt/<env>/<region>
mise exec -- terragrunt run --all -- plan -lock=false
# apply/destroy: humans/CI only — deliberately absent here
```

## Git hooks and CI checks

- [`lefthook.yml`](lefthook.yml) (wired up by the root `lefthook.yml`): `terragrunt hcl fmt` on staged `.hcl` files
- CI (`.github/workflows/validate.yml`): checkov, Trivy (vuln/secret/misconfig) and OSV scanner

## Relevant rule files

- [Terragrunt conventions](../.agents/rules/iaac/terragrunt.md)
- [AWS resource conventions](../.agents/rules/iaac/aws-resources.md)
- [Secrets handling](../.agents/rules/iaac/secrets.md)

## External docs

- [iaac/docs/README.md](docs/README.md) — full IaC reference
- [iaac/docs/QUICKSTART.md](docs/QUICKSTART.md) — onboard a new engineer
- [iaac/docs/BOOTSTRAP.md](docs/BOOTSTRAP.md) — initial AWS account setup
- [iaac/docs/GITHUB_SECRETS.md](docs/GITHUB_SECRETS.md) — GitHub Actions secrets and variables
