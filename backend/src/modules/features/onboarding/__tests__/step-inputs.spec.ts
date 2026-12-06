import 'reflect-metadata';
import { DistanceUnit, Weekday } from '@modules/domain/runner-profile/entities/onboarding.enums';
import { ValidationPipe } from '@nestjs/common';
import { AvailabilityInput } from '../dto/availability.input';
import { RunningNowInput } from '../dto/running-now.input';

/** The end-to-end app does not install the validation pipe the running app has. */
describe('onboarding step inputs under the validation pipe', () => {
  const pipe = new ValidationPipe({
    transform: true,
    whitelist: true,
    forbidNonWhitelisted: true,
    transformOptions: { enableImplicitConversion: true },
  });

  it.each<[string, new () => object, object]>([
    [
      'Your running now as a distance',
      RunningNowInput,
      { distanceUnit: DistanceUnit.MILES, weeklyDistanceMetres: 0, longestEasyMinutes: 0 },
    ],
    [
      'Your running now as time, with the distance null',
      RunningNowInput,
      {
        distanceUnit: DistanceUnit.KILOMETRES,
        weeklyDistanceMetres: null,
        weeklyMinutes: 90,
        longestEasyMinutes: 30,
      },
    ],
    ['Availability', AvailabilityInput, { days: [{ day: Weekday.MONDAY, minutes: 30 }] }],
  ])('lets %s through unchanged', async (_case, metatype, value) => {
    const through = await pipe.transform(value, { type: 'body', metatype });

    expect(JSON.parse(JSON.stringify(through))).toEqual(value);
  });
});
