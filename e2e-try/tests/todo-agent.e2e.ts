import { test } from '@e2e-dev/web';
import { expect } from 'e2e';

test('エージェントがタスクを追加する', async ({ app, agent, screen }) => {
  await app.open('/');
  await agent.act('「牛乳を買う」というタスクを追加する');
  await expect(screen.getByRole('listitem')).toContainText('牛乳を買う');
});
