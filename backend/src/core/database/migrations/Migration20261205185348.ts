import { Migration } from '@mikro-orm/migrations';

export class Migration20261205185348 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "distance_unit" text check ("distance_unit" in ('KILOMETRES', 'MILES')) null, add column "weekly_distance_metres" int null, add column "weekly_minutes" int null, add column "longest_easy_minutes" int null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "distance_unit", drop column "weekly_distance_metres", drop column "weekly_minutes", drop column "longest_easy_minutes";`);
  }

}
