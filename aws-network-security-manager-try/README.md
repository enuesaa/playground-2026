# AWS Network Security Manager

- 2026年9月にGA
- Firewall Manager の後継と言われているサービス
- ユースケース・使い方はほぼ同じ
- 組織レベルでテンプレを作ってそれを適用していくイメージ
- 対応リソースは WAF と Network Firewall らしい
  - Firewall Manager は Security Group とかもいけたがこっちはできないっぽい
- 全体的に UI はわかりやすい
- が概念がいくつかあるので初めは混乱するかも。ただ使っていくうちに慣れそうなレベル
- デプロイすると数分以内にはWAFに反映されてた
- WAF 側でもルールが適用されているのはわかるが、その詳細は見れないっぽい
  - 例えばマネージドルールの何が適用されているかわからない。
  - これは課題に思った。

## Links
- https://aws.amazon.com/about-aws/whats-new/2026/09/network-security-manager-us-east-va/
