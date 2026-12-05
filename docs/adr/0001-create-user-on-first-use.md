# Create the user row on first use

The database user is created by the authenticated `me` query (find-or-create keyed on the Cognito `sub`, email taken from the verified id token), not by a PostConfirmation trigger calling a webhook. cognito-local runs no triggers, so the webhook path never worked locally, and federated sign-in does not take the normal confirmation path. The webhook and its trigger stay deployed until first-use creation is proven on dev, then are removed.

## Consequences

Clients must call `me` after sign-in before relying on a user row, and both clients send the id token (the access token carries no email). A confirmed account that never signs in has no user row.
