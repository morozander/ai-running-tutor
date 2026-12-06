import { DriverException } from '@mikro-orm/core';
import type { EntityManager } from '@mikro-orm/postgresql';
import { RunnerProfile } from '@modules/domain/runner-profile/entities/runner-profile.entity';
import type { RunnerProfileService } from '@modules/domain/runner-profile/services/runner-profile.service';
import { OnboardingService } from '../services/onboarding.service';

describe('OnboardingService', () => {
  describe('saveStep', () => {
    it('fails without the date of birth when the database refuses the statement', async () => {
      const refusal = new DriverException(
        new Error(`update "runner_profiles" set "date_of_birth" = '1990-05-17' - timeout`),
      );
      // The work runs, and the flush that commits it is refused.
      const em = {
        transactional: async (work: (tx: object) => Promise<unknown>) => {
          await work({ findOne: jest.fn().mockResolvedValue({}) });
          throw refusal;
        },
      } as unknown as EntityManager;
      const profiles = {
        findByAccountId: jest.fn().mockResolvedValue(RunnerProfile.startFor('account-1')),
      } as unknown as RunnerProfileService;
      const service = new OnboardingService(em, profiles);

      const failure = await service
        .saveStep('account-1', (profile, now) =>
          profile.saveAboutYou({ dateOfBirth: '1990-05-17' }, now),
        )
        .catch((error: Error) => error);

      expect(failure).toBeInstanceOf(Error);
      const { message, stack } = failure as Error;
      expect(message).toContain('Database statement failed');
      expect(`${message}\n${stack}`).not.toContain('1990-05-17');
    });
  });
});
