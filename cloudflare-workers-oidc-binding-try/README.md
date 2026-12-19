# Cloudflare Workers OIDC Binding

- Cloudflare Workers で OIDC によるワークロードIDフェデレーションをできるようになった
  - http://blog.cloudflare.com/oidc-workers-bindings
- 仕組みは GitHub Actions の場合と同じ
- AWS IAM に Identity Provider を登録（Cloudflare）
- AWS IAM Role を作成
- その情報を wrangler.jsonc に渡す
- そうしたら AWS API をコールできるようになる


### セットアップ
```bash
aws iam create-open-id-connect-provider \
  --url "https://oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated" \
  --client-id-list "sts.amazonaws.com"
```

IAM Role の信頼ポリシー
```json
{
	"Version": "2012-10-17",
	"Statement": [
		{
			"Effect": "Allow",
			"Principal": {
				"Federated": "arn:aws:iam::<AWS_ACCOUNT_ID>:oidc-provider/oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated"
			},
			"Action": "sts:AssumeRoleWithWebIdentity",
			"Condition": {
				"StringEquals": {
					"oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated:aud": "sts.amazonaws.com",
					"oidc.cloudflare.com/accounts/<ACCOUNT_ID>/federated:sub": "worker:<WORKER_ID>"
				},
				"Bool": {
					"sts:RoleAuthorizedByIdp": "true"
				}
			}
		}
	]
}
```

### Links
- https://developers.cloudflare.com/workers/configuration/federated-credentials/
