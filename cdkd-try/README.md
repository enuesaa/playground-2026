# cdkd

- CDKのランタイム？
  - 内部では CloudFormation を呼ばないらしい
  - 代わりに AWS API を叩く
- そのため CloudFormation 前提で考える必要がないというか、柔軟になっている認識
- サクッとリソース作るにはいいかも
  - 地味に cdkd bootstrap で state bucket を作ってくれるのがべんり


```bash
### install
npm i -g @cdkd/cli

### create cdk project
npx aws-cdk init app --language typescript

### cdkd
cdkd bootstrap    # creates a state bucket (like the state bucket of terraform)
cdkd deploy --dry-run
cdkd deploy
cdkd destroy
```

## Links
- https://github.com/go-to-k/cdkd
