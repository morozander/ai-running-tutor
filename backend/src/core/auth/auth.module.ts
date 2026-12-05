import { Module } from '@nestjs/common';
import { CognitoService } from './cognito/cognito.service';
import { idTokenVerifierProvider } from './cognito/id-token-verifier';
import { AuthGuard } from './guards/auth.guard';
import { RolesGuard } from './guards/roles.guard';

@Module({
  providers: [RolesGuard, AuthGuard, CognitoService, idTokenVerifierProvider],
  exports: [RolesGuard, AuthGuard, CognitoService],
})
export class AuthModule {}
