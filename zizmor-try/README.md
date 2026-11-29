# zizmor

- GitHub Actions のリンター
- 比較的厳格めっぽい

install
```bash
brew install zizmor
```

check
```
$ ➜ zizmor ci.yaml
 INFO zizmor: 🌈 zizmor v1.33.1
 WARN audit: zizmor: zizmor is running in offline mode by default; some audits and auto-fixes will not be available. see https://docs.zizmor.sh/usage/#operating-modes for details
 INFO audit: zizmor: 🌈 completed ci.yaml
warning[artipacked]: credential persistence through GitHub Actions artifacts
  --> ci.yaml:12:9
   |
12 |       - uses: actions/checkout@v4
   |         ^^^^^^^^^^^^^^^^^^^^^^^^^ does not set persist-credentials: false
   |
   = note: audit confidence → Low
   = note: this finding has an auto-fix

warning[excessive-permissions]: overly broad permissions
  --> ci.yaml:9:3
   |
 9 | /   test:
10 | |     runs-on: ubuntu-latest
11 | |     steps:
12 | |       - uses: actions/checkout@v4
...  |
15 | |       - run: pnpm install
16 | |       - run: pnpm build
   | |                        ^
   | |                        |
   | |________________________this job
   |                          default permissions used due to no permissions: block
   |
   = note: audit confidence → Medium

error[unpinned-uses]: unpinned action reference
  --> ci.yaml:12:15
   |
12 |       - uses: actions/checkout@v4
   |               ^^^^^^^^^^^^^^^^^^^ action is not pinned to a hash (required by blanket policy)
   |
   = note: audit confidence → High
```

直せるものは --fix=all でなおしてくれる
```bash
$ zizmor ci.yaml --fix=all
```

## Links
- https://docs.zizmor.sh/
