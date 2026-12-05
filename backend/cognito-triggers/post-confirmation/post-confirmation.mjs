/**
 * Cognito Post Confirmation Trigger
 *
 * Creates user in the database via backend webhook after successful signup.
 * No bundled dependencies: native fetch + the AWS SDK v3 shipped in the nodejs22.x runtime.
 *
 * Environment variables:
 *   - WEBHOOK_URL: Backend webhook endpoint (e.g., https://api.example.com/webhooks/cognito/user-confirmed)
 *   - WEBHOOK_SECRET_ARN: Secrets Manager secret (the backend's `lambda/be`) whose JSON
 *     holds the WEBHOOK_SECRET key the backend verifies
 *   - WEBHOOK_SECRET: Optional plain value, used instead of the ARN (local runs)
 *
 * @see https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-lambda-post-confirmation.html
 */

// Cached across warm invocations; reset on failure so the next call retries.
let webhookSecretPromise;

const loadWebhookSecret = async () => {
  const { WEBHOOK_SECRET, WEBHOOK_SECRET_ARN } = process.env;
  if (WEBHOOK_SECRET) return WEBHOOK_SECRET;
  if (!WEBHOOK_SECRET_ARN) {
    console.error(
      'Neither WEBHOOK_SECRET nor WEBHOOK_SECRET_ARN is set; the backend will reject the webhook',
    );
    return undefined;
  }

  // Lazy import: the SDK ships with the Lambda runtime, so local runs using WEBHOOK_SECRET need not install it.
  const { GetSecretValueCommand, SecretsManagerClient } = await import(
    '@aws-sdk/client-secrets-manager'
  );
  const client = new SecretsManagerClient({});
  const { SecretString } = await client.send(
    new GetSecretValueCommand({ SecretId: WEBHOOK_SECRET_ARN }),
  );
  const secret = JSON.parse(SecretString ?? '{}').WEBHOOK_SECRET;
  if (!secret) {
    console.error('Secret has no WEBHOOK_SECRET key; the backend will reject the webhook');
  }
  return secret;
};

const getWebhookSecret = () => {
  webhookSecretPromise ??= loadWebhookSecret().catch((error) => {
    webhookSecretPromise = undefined;
    throw error;
  });
  return webhookSecretPromise;
};

export const handler = async (event) => {
  if (event.triggerSource !== 'PostConfirmation_ConfirmSignUp') {
    return event;
  }

  const { WEBHOOK_URL } = process.env;

  if (!WEBHOOK_URL) {
    console.error('WEBHOOK_URL environment variable is not set');
    return event;
  }

  const {
    sub: userId,
    email,
    given_name: firstName,
    family_name: lastName,
  } = event.request.userAttributes;

  try {
    const webhookSecret = await getWebhookSecret();
    const response = await fetch(WEBHOOK_URL, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        ...(webhookSecret && { 'X-Webhook-Secret': webhookSecret }),
      },
      body: JSON.stringify({
        userId,
        email,
        firstName: firstName || null,
        lastName: lastName || null,
      }),
    });

    if (!response.ok) {
      const text = await response.text();
      console.error(`Webhook failed: ${response.status} - ${text}`);
    } else {
      console.log(`User ${userId} created via webhook`);
    }
  } catch (error) {
    console.error('Webhook error:', error.message);
    throw error;
  }

  return event;
};
