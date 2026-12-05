import { Migration } from '@mikro-orm/migrations';

export class Migration20261205191415 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "past_race" jsonb null, add column "cooper_result_metres" int null, add column "long_run_day" text check ("long_run_day" in ('MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY')) null, add column "has_cross_training_access" boolean null, add column "perceived_aerobic_comfort" int null, add column "has_heart_rate_monitor" boolean null, add column "lactate_threshold_heart_rate" jsonb null, add column "measured_max_heart_rate" jsonb null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "past_race", drop column "cooper_result_metres", drop column "long_run_day", drop column "has_cross_training_access", drop column "perceived_aerobic_comfort", drop column "has_heart_rate_monitor", drop column "lactate_threshold_heart_rate", drop column "measured_max_heart_rate";`);
  }

}
