import { Migration } from '@mikro-orm/migrations';

export class Migration20261205185425 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "goal_track" text check ("goal_track" in ('FINISH_LINE', 'PERFORMANCE', 'LONGEVITY')) null, add column "race_distance" text check ("race_distance" in ('FIVE_K', 'TEN_K', 'HALF_MARATHON', 'MARATHON')) null, add column "target_time_seconds" int null, add column "goal_date" date null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "goal_track", drop column "race_distance", drop column "target_time_seconds", drop column "goal_date";`);
  }

}
