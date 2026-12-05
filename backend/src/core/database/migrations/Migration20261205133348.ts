import { Migration } from '@mikro-orm/migrations';

export class Migration20261205133348 extends Migration {

  // Hand-edited from the generated file: its no-op `type varchar(255)` statements are
  // gone, and `down` is conditional.
  override async up(): Promise<void> {
    this.addSql(`alter table "users" alter column "first_name" drop not null;`);
    this.addSql(`alter table "users" alter column "last_name" drop not null;`);
  }

  // Accounts created on first use have no names. NOT NULL comes back only on a column
  // that holds no nulls, so rolling back never fails on, or rewrites, existing rows.
  override async down(): Promise<void> {
    for (const column of ['first_name', 'last_name']) {
      this.addSql(`
        do $$ begin
          if not exists (select 1 from "users" where "${column}" is null) then
            alter table "users" alter column "${column}" set not null;
          end if;
        end $$;
      `);
    }
  }

}
