# gh secure

- GitHub のリポジトリ設定がセキュアか確認できる

```bash
$ gh extension install GitHubSecurityLab/gh-secure
$ gh secure status

══════════════════════════════════════════════════════════════════════
GitHub Security Features Enablement Tool
══════════════════════════════════════════════════════════════════════
  Following GitHub Security Lab best practices
  ℹ Detected repository: enuesaa/playground-2026

══════════════════════════════════════════════════════════════════════
Security Feature Status for enuesaa/playground-2026
══════════════════════════════════════════════════════════════════════
  ✗ Branch Protection — not enabled
  ✗ Private Vulnerability Reporting — not enabled
  ✓ Secret Scanning Push Protection
  ✗ Dependabot Alerts — not enabled
  ✗ Dependabot Security Updates — not enabled
  ✗ Code Scanning (CodeQL) — not enabled

  1/6 features enabled
```

## Links
- https://github.com/GitHubSecurityLab/gh-secure
