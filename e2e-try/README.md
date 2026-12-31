# e2e

- E2Eテストのツール
- 名前そのまんまだが
- playwirght とかそのレイヤー
- 実装は TypeScript らしい
- 自然言語でテストをかける

```bash
pnpm init
pnpm dlx e2e init
pnpm i -D @e2e-dev/acp @agentclientprotocol/claude-agent-acp
pnpm dlx @e2e-dev/web install chromium

# serve
pnpm serve -l 3000 .

# e2e
pnpm e2e doctor
pnpm e2e run tests/todo.e2e.ts
pnpm e2e run tests/todo-agent.e2e.ts --headed
pnpm e2e run tests/todo-agent.e2e.ts
pnpm e2e cache ls
```

## Links
- https://e2e.com
- https://zenn.dev/ubie_dev/articles/81194bee65de6a
