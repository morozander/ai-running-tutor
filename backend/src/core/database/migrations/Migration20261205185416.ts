import { Migration } from '@mikro-orm/migrations';

export class Migration20261205185416 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "injury_history" jsonb null, add column "current_pain" text check ("current_pain" in ('NONE', 'NIGGLE', 'SHARP')) null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "injury_history", drop column "current_pain";`);
  }

}
