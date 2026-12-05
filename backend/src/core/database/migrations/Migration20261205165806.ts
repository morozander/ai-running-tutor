import { Migration } from '@mikro-orm/migrations';

export class Migration20261205165806 extends Migration {

  override async up(): Promise<void> {
    this.addSql(`create table "runner_profiles" ("id" uuid not null default gen_random_uuid(), "created_at" timestamptz not null, "updated_at" timestamptz not null, "deleted_at" timestamptz null, "account_id" uuid not null, "date_of_birth" date null, constraint "runner_profiles_pkey" primary key ("id"));`);
    this.addSql(`alter table "runner_profiles" add constraint "runner_profiles_account_id_unique" unique ("account_id");`);

    this.addSql(`alter table "runner_profiles" add constraint "runner_profiles_account_id_foreign" foreign key ("account_id") references "users" ("id") on update cascade on delete cascade;`);
  }

  override async down(): Promise<void> {
    this.addSql(`drop table if exists "runner_profiles" cascade;`);
  }

}
