# AWS Inspector

- 昔に比べて機能が増えている印象
- コードリポジトリスキャンってのが増えてた
  - https://dev.classmethod.jp/articles/amazon-inspector-code-security-shift-security-development/
  - GitHub へアプリを追加して、指定のリポジトリについて脆弱性をスキャンできる様子
  - PR作成時に自動でスキャンできる
    <img src="./sample.png" width="300px" />
  - また修正PRも作ってくれる？らしい
  - オンデマンドスキャン（ボタンクリックでその場で）もできる
  - 依存ライブラリのチェックもそうだが静的アプリケーションセキュリティテスト(SAST)もしてくれるそう
    - https://docs.aws.amazon.com/ja_jp/inspector/latest/user/code-security-assessments.html
- AMI 自体のスキャンもできるようになったっぽい
  - https://aws.amazon.com/jp/about-aws/whats-new/2026/11/ec2-amis-scanned-through-inspector/
  - EC2とは別の設定。マシンイメージスキャンを有効化する
- Google Cloud や Azure のリソースもスキャンできる
- デフォルトで全部有効っぽいので、スキャン対象を決めたら絞り込んだ方がいい。
  - Lambda のコードスキャンはオフみたいな。
