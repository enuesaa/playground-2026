# CrowdSec

- fail2ban にも似てるがこっちはコンテナにしたりできるらしい

## Commands

Setup
```bash
### Install
curl -s https://install.crowdsec.net | sudo sh
apt install -y crowdsec crowdsec-firewall-bouncer-nftables

### ルール設定
cscli collections install crowdsecurity/apache2
tee /etc/crowdsec/acquis.d/apache2.yaml <<'EOF'
filenames:
  - /var/log/apache2/*.log
labels:
  type: apache2
EOF

### reload
systemctl reload crowdsec

### 設定確認
cscli collections list
cscli bouncers list
cscli metrics

### アラート確認
cscli alerts list
cscli decisions list

### ブロック解除
cscli decisions delete --all

### シグナルを共有しない
### https://docs.crowdsec.net/docs/configuration/crowdsec_configuration/#sharing
tee /etc/crowdsec/config.yaml.local <<'EOF'
api:
  server:
    online_client:
      sharing: false
EOF

systemctl restart crowdsec
cscli capi status
```

## ルール
404が3回でブロック
```bash
tee /etc/crowdsec/scenarios/http-404-3.yaml <<'EOF'
type: leaky
name: custom/http-404-3
description: "3 HTTP 404 responses from one IP"
filter: "evt.Meta.log_type == 'http_access-log' && evt.Meta.http_status == '404'"
groupby: evt.Meta.source_ip
capacity: 2
leakspeed: 10s
blackhole: 1m
labels:
  remediation: true
  service: http
EOF
```

IPアドレスをallowする
```bash
cscli allowlists create myip -d "my ip"
cscli allowlists add myip <ip>
cscli allowlists remove myip <ip>
```

特定のパスにリクエストしたらブロックする
```bash
tee /etc/crowdsec/scenarios/http-blocked-path.yaml <<'EOF'
type: trigger
name: custom/http-blocked-path
description: "Request to a blocked path"
filter: "evt.Meta.log_type == 'http_access-log' && evt.Meta.http_path startsWith '/secret'"
groupby: evt.Meta.source_ip
blackhole: 1m
labels:
  remediation: true
  service: http
EOF
```

POST リクエスト1回でブロックする
```bash
tee /etc/crowdsec/scenarios/http-post-block.yaml <<'EOF'
type: trigger
name: custom/http-post-block
description: "POST request"
filter: "evt.Meta.log_type == 'http_access-log' && evt.Meta.http_verb == 'POST'"
groupby: evt.Meta.source_ip
blackhole: 1m
labels:
  remediation: true
  service: http
EOF
```

## Links
- https://docs.crowdsec.net/u/getting_started/installation/linux/
