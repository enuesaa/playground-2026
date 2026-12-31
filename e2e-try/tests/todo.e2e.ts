import { test } from '@e2e-dev/web';
import { expect } from 'e2e';

test('ロケーターでタスクを追加する', async ({ app, screen }) => {
  await app.open('/');
  await screen.getByLabel('タスク名').fill('牛乳を買う');
  await screen.getByRole('button', { name: '追加' }).tap();
  await expect(screen.getByRole('listitem')).toContainText('牛乳を買う');
});
