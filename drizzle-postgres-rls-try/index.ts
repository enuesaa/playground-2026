import { drizzle } from 'drizzle-orm/node-postgres';
import { sql } from 'drizzle-orm';
import { pets } from './schema';

const db = drizzle('postgres://postgres:pass@localhost:5432/postgres', { logger: true });

const setupData = async () =>
  await db.insert(pets).values([
    { owner: 'taro', name: 'Pochi' },
    { owner: 'taro', name: 'Koro' },
    { owner: 'taro', name: 'Mike' },
    { owner: 'hanako', name: 'Tama' },
    { owner: 'hanako', name: 'Nyan' },
    { owner: 'jiro', name: 'Shiro' },
    { owner: 'jiro', name: 'Kuro' },
    { owner: 'jiro', name: 'Buchi' },
    { owner: 'jiro', name: 'Mame' },
    { owner: 'sakura', name: 'Hana' },
    { owner: 'sakura', name: 'Momo' },
    { owner: 'ken', name: 'Rex' },
  ]);

const selectAsUser = (user: string) =>
  db.transaction(async (tx) => {
    await tx.execute(sql`set local role player`);
    await tx.execute(sql`select set_config('app.user', ${user}, true)`);
    return tx.select().from(pets);
  });

async function main() {
  await setupData()

  // select all
  // RLSが効かない
  const all = await db.select().from(pets);
  console.log('管理者(全部):', all.length, '匹');

  // RLSが効く
  const rows = await selectAsUser('taro');
  console.log('taro: ', rows.map((r) => r.name).join(', '));
  process.exit(0);
}
main();