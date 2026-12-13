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

## Links
- https://docs.crowdsec.net/u/getting_started/installation/linux/
