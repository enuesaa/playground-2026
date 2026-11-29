# AWS Systems Manager Google Cloud VM Connector

- Systems Manager に Google Cloud の VM をハイブリッドアクティベーションするための専用の Connector ができた
- これまではたぶんオンプレミスと同様のステップが必要で、作業コストが発生しがちだが、今回のこれによりスクリプト1つ流せば Google Cloud に必要なリソースを作成してくれる
- 仕組みとしてはサービスアカウントを使っているっぽい
  `AWSのIAMロールがOIDCトークンを発行し、GCPのWorkload Identity Poolがそれを検証して受け入れる。そのIDがサービスアカウントをimpersonate(assume)し、その権限でVM Manager経由でSSM Agentを導入、以降はSSM Agentが自力でAWS SSMに登録される` らしい。AIによると。
- 実際試してみたら上手くいった
  - ただ若干怖い
  - 本気で導入するなら仕組みを完全に理解した方がいい

## Links
- https://aws.amazon.com/jp/about-aws/whats-new/2026/11/systems-manager-google-cloud-support/
- https://dev.classmethod.jp/articles/ssm-cloud-connector-google-cloud-vm/
