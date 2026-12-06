# AWS Verified Access

- 去年も触ったけどリトライ
https://github.com/enuesaa/playground-2025/tree/main/aws-verified-access-try
- エンドポイントが有効になるまで数十分くらいかかる
- エンドポイントが有効になったらコンフィグファイルをダウンロードできるようになる
  - のでそれを Connectivity Client のディレクトリにおく必要あり
  - https://dev.classmethod.jp/articles/verified-access-zero-trust-resources-non-https-ga/
  - https://qiita.com/iuliuschan/items/4d11c4d52aa174b0df9e
- エンドポイントの裏に NLB をおけた。
  - 頑張ればこれで節約できそう
  - 複数のポートを指定できる
- ポリシーの例
  - Verified Access 信頼プロバイダーの名前に依存するので注意 (testvetのところ)
    ```cedar
    permit(principal, action, resource) when {
      context.testvet.user.email.address == "example@example.com" &&
      context.testvet.user.email.verified == true
    };
    ```
  - playground
  https://cedarpolicy.com/en/aws-verified-access