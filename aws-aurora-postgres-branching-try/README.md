# AWS Aurora PostgreSQL Branching

- ブランチを作れるみたい
- PlanetScale みたいに
- AWSコンソールにブランチを作成というボタンがある
  - DBクラスターを指定してブランチを作成できる
  - 作成の際はブランチめいとACUの指定が必要
  - ちなみに親クラスターのACUの値は反映されてなさそうだったので注意する必要あり。意図せず大きな値になるかも
  - 有効期限はデフォルトで24時間。最大90日間置いておける様子
- ブランチからブランチを作れるっぽい
- マージはできないっぽい
- 親クラスターを消すとブランチもきえる
- 東京リージョンにはまだない

## Links
- https://aws.amazon.com/about-aws/whats-new/2026/12/aurora-postgresql-branching-preview/
