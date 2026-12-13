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
```

## Links
- https://docs.crowdsec.net/u/getting_started/installation/linux/
