import type { E2EConfig } from 'e2e';
import { web } from '@e2e-dev/web';
import { claudeCode } from '@e2e-dev/acp';

export default {
  agents: {
    default: { executor: claudeCode({ model: 'sonnet' }) },
  },
  targets: [{
    engine: web(),
    app: { url: 'http://localhost:3000' },
  }],
} satisfies E2EConfig;