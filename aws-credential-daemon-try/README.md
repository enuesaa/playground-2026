# AWS Credential Daemon

- クレデンシャルを読む/書くためのデーモン
- Mac/Linuxに対応。プレビュー中だが。
- ポイントは2つと認識
   - ファイルに平文で保存するのではなくいわゆるシークレットストアに暗号化して保存する
   - 必要なときに短期クレデンシャルを発行する
- EC2ではNitroTPMを有効化 & 対応AMIを使う必要あるらしい
  - https://dev.classmethod.jp/articles/aws-credential-daemon-preview/
  - https://sunnycloud.jp/column/2022/05/014

### Commands
Ubuntu へインストールしてみた
```bash
### Install
$ curl -fLO https://github.com/aws/credential-daemon/releases/latest/download/credsd-linux-aarch64.tar.gz
$ tar xzf credsd-linux-aarch64.tar.gz
$ sudo install -m 0755 credsd-linux-aarch64/credsd credsd-linux-aarch64/creds /usr/local/bin/

### 保存先をファイルへ。セキュアじゃないのでWARNが出る
$ sudo credsd install --storage-backend file
WARN encryption key protected by filesystem permissions only — any process running as this user can read the key and exfiltrate sealed credentials backend="file"
Created symlink '/etc/systemd/system/sockets.target.wants/credsd.socket' → '/etc/systemd/system/credsd.socket'.
credsd installed as a system service. It will start on demand.

$ credsd status
installed: true
running:   false
binary:    /usr/local/bin/credsd
args:      --storage-backend file serve --system --insecure-backend
backend:   file
data dir:  /var/lib/credsd
socket:    /run/credsd/credsd.sock

### アクセスキーの登録
$ creds bootstrap --credential test aws-iam-user --access-key-id xxx --region xxx
Secret access key:

### ~/.aws/config へクレデンシャルの読み取りのフックコマンドをきさい
$ mkdir -p ~/.aws && printf '[profile test]\ncredential_process = /usr/local/bin/creds get --credential test --format credential-process\n' >> ~/.aws/config

$ creds list
CREDENTIAL      KIND                STATUS TAGS
test            session_credentials active

$ creds get --credential test --format credential-process
{"AccessKeyId":"xxx","Expiration":"2026-12-05T19:17:43Z",

$ AWS_PROFILE=test aws s3api list-buckets
{
    "Buckets": [
```

### Links
- https://docs.aws.amazon.com/cli/latest/userguide/getting-started-credsd-install.html
