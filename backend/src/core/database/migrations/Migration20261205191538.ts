import { Migration } from '@mikro-orm/migrations';

export class Migration20261205191538 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "finished_at" timestamptz null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "finished_at";`);
  }

}
