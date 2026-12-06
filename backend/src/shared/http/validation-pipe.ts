import { ValidationPipe } from '@nestjs/common';

/** The input validation every entry point installs, and the e2e app with them. */
export function buildValidationPipe(): ValidationPipe {
  return new ValidationPipe({
    transform: true,
    whitelist: true,
    forbidNonWhitelisted: true,
    transformOptions: {
      enableImplicitConversion: true,
    },
  });
}
