import { Migration } from '@mikro-orm/migrations';

export class Migration20261205185543 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" add column "availability" jsonb null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop column "availability";`);
  }

}
