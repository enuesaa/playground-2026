# CodeBuild Lambda MicroVM

- CodeBuild の実行環境として Lambda MicroVM を選べるようになった
- 例えば MicroVM の Python 3.15 ランタイムを選択すると、python3.15 を使えるようになる
  - Web Function とこんがらがっているが、これは MicroVM なので、普通に Linux を使う感覚と変わらない

```yaml
version: 0.2

phases:
  build:
    commands:
      - ls -la
      - echo "Hello World"
      - python3 --version
```

## Links
- https://aws.amazon.com/about-aws/whats-new/2026/12/codebuild-lambda-microvm-support/
- https://dev.classmethod.jp/articles/aws-codebuild-lambda-microvm-compute/
