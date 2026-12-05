# AWS SCP

- 正式名称はサービスコントロールポリシー
- まあAWS Organizationで機能を制限するための仕組み
- 確か記憶では拒否しかできないはず

### パリリージョンの使用禁止
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DenyParisRegion",
      "Effect": "Deny",
      "NotAction": [
        "cloudfront:*",
        "iam:*",
        "organizations:*",
        "route53:*",
        "support:*"
      ],
      "Resource": "*",
      "Condition": {
        "StringEquals": {
          "aws:RequestedRegion": "eu-west-3"
        }
      }
    }
  ]
}
```
https://dev.classmethod.jp/articles/scp-region-limit/

### IAMユーザーの作成禁止
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "DenyIAMUserCreation",
      "Effect": "Deny",
      "Action": [
        "iam:CreateUser"
      ],
      "Resource": "*"
    }
  ]
}
```
