import { Migration } from '@mikro-orm/migrations';

export class Migration20261205195328 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`alter table "runner_profiles" drop constraint "runner_profiles_account_id_unique";`);

    this.addSql(`create unique index "runner_profiles_account_id_unique_active" on "runner_profiles" ("account_id") where "deleted_at" is null;`);
  }

  override async down(): Promise<void> {
    this.addSql(`drop index "runner_profiles_account_id_unique_active";`);

    this.addSql(`alter table "runner_profiles" add constraint "runner_profiles_account_id_unique" unique ("account_id");`);
  }

}
