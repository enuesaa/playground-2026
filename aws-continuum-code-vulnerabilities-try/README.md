# AWS Continuum Code Vulnerabilities

- 脆弱性を見つけてくれるやつ
- GitHub / GitLab / S3 と連携して、定期的に？チェックしてくれる様子？
- GitHub へは GitHub App をインストールして連携する
  - エラーが出て連携できなかった
  - まだ不安定なのかもしれない
  - S3 接続もダメそうだった
    - 必要な権限
    https://docs.aws.amazon.com/ja_jp/continuum/latest/userguide/cv-getting-started.html#cv-getting-started-s3
  - 後日試したら Integration は作成できたけど 環境の作成はできなかった
    - 権限エラーらしいけど多分違う
    - やっぱり何度試してもできない
    - https://repost.aws/questions/QUcnaSSZLLRXefmhMvoFlOjQ/creating-environment-in-aws-continuum-results-in-accessdenied
- 東京リージョンにはまだない

## Links
- https://aws.amazon.com/jp/blogs/news/aws-continuum-for-code-vulnerabilities-is-now-generally-available/
- https://dev.classmethod.jp/articles/aws-continuum-code-vulnerabilities-ga/
- https://blog.usize-tech.com/aws-continuum-code/
