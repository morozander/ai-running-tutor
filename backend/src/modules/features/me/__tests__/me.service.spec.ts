import { UniqueConstraintViolationException } from '@mikro-orm/core';
import type { EntityManager } from '@mikro-orm/postgresql';
import { UserRole } from '@modules/domain/user/entities/user.entity';
import type { UserService } from '@modules/domain/user/services/user.service';
import { MeService } from '../services/me.service';

describe('MeService', () => {
  describe('signedInUser', () => {
    it('rethrows a unique violation on a constraint it does not know', async () => {
      const violation = new UniqueConstraintViolationException(
        Object.assign(new Error('duplicate key'), { constraint: 'users_nickname_unique' }),
      );
      const em = {
        persistAndFlush: jest.fn().mockRejectedValue(violation),
        clear: jest.fn(),
        flush: jest.fn(),
      } as unknown as EntityManager;
      const users = { findByIdOrNull: jest.fn().mockResolvedValue(null) } as unknown as UserService;

      const result = new MeService(em, users).signedInUser({
        userId: 'sub-1',
        email: 'runner@example.com',
        role: UserRole.USER,
      });

      await expect(result).rejects.toBe(violation);
    });
  });
});
