import { pgTable, serial, text, pgPolicy, pgRole } from 'drizzle-orm/pg-core';
import { sql } from 'drizzle-orm';

export const player = pgRole('player').existing();

export const pets = pgTable('pets', {
  id: serial().primaryKey(),
  owner: text().notNull(),
  name: text().notNull(),
}, (t) => [
  pgPolicy('own_pets', {
    for: 'all',
    to: player,
    using: sql`${t.owner} = current_setting('app.user', true)`,
    withCheck: sql`${t.owner} = current_setting('app.user', true)`,
  }),
]);
