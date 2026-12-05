import { registerAs } from '@nestjs/config';

export type CognitoConfig = {
  userPoolId: string;
  clientId: string;
  clientSecret?: string;
  region: string;
  /**
   * Token issuer the API trusts. Derived from region and pool id; COGNITO_ISSUER
   * overrides it for cognito-local.
   */
  issuer: string;
  webhookSecret?: string;
  /**
   * EXPLICIT local-dev opt-in (WEBHOOK_ALLOW_UNVERIFIED=true) to skip webhook
   * secret verification. A missing WEBHOOK_SECRET alone NEVER bypasses
   * verification — absence of config fails closed.
   */
  webhookAllowUnverified: boolean;
};

export const COGNITO_CONFIG_KEY = 'cognito';

export default registerAs<CognitoConfig>(COGNITO_CONFIG_KEY, () => {
  const userPoolId = process.env.COGNITO_USER_POOL_ID || '';
  const region = process.env.AWS_REGION || 'eu-central-1';

  return {
    userPoolId,
    clientId: process.env.COGNITO_CLIENT_ID || '',
    clientSecret: process.env.COGNITO_CLIENT_SECRET || undefined,
    region,
    issuer:
      process.env.COGNITO_ISSUER || `https://cognito-idp.${region}.amazonaws.com/${userPoolId}`,
    webhookSecret: process.env.WEBHOOK_SECRET || undefined,
    webhookAllowUnverified: process.env.WEBHOOK_ALLOW_UNVERIFIED === 'true',
  };
});
