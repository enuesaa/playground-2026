# Continuum For Software Supply Chain

- 依存ライブラリのインストール（追加）じにチェックする系
- AWS へログインする必要あり
- 東京リージョンにまだない
- カスタムポリシーを作成可能
- 何をインストールしたかわかる
  - 思ったより興味深いと思った

```bash
npm install -g @aws-continuum/continuum-supply-chain-firewall
AWS_REGION=us-east-1 cscf npm install express
```

## Links
- https://aws.amazon.com/jp/blogs/news/aws-continuum-end-to-end-security-ai-agents/
