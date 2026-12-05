# 07: Require email confirmation in deployed environments and remove the webhook

Spec: [Account sign-up and sign-in](../spec.md) · Decisions: [ADR 0001](../../../docs/adr/0001-create-user-on-first-use.md)

**What to build:** In dev, staging and production, new accounts must confirm their email by code, and the user row comes only from the first `me`. The old trigger-and-webhook path is gone.

**Blocked by:** 03, 05, and first-use user creation proven on dev

**Status:** ready-for-human

- [ ] Before starting: on dev, a fresh sign-up via web and phone creates the user row through `me`.
- [ ] On dev, a forced session refresh is proven on web and on phone (cognito-local can't refresh).
- [ ] On dev, resending the confirmation code is proven (cognito-local can't resend).
- [ ] The auto-confirm pre-sign-up and the post-confirmation triggers are unwired and their Lambdas removed; the custom-message trigger stays.
- [ ] The webhook controller, its config and secret usage are removed.
- [ ] Backend rule examples that point at the webhook (architecture, background-work, feature-modules, exceptions, auth) get new references; adapters re-synced.
- [ ] Rollback documented: redeploy the previous backend and re-apply the previous Terragrunt.
- [ ] Infra plan reviewed by a human before apply.
