# fail2ban

- ウェブサーバーのログを見て怪しいリクエストを自動でブロックできる
- 例えばレスポンスのステータス403が10分以内に3回あったらみたいな。
- Apache や Nginx に対応

## Commands
構築
```bash
apt update
apt install -y apache2 fail2ban

### フィルタ設定
tee /etc/fail2ban/filter.d/apache-404.conf <<'EOF'
[Definition]
failregex = ^<HOST> .* "[A-Z]+ .*" 404 
ignoreregex =
EOF

tee /etc/fail2ban/jail.local <<'EOF'
[apache-404]
enabled = true
port = http,https
filter = apache-404
logpath = /var/log/apache2/access.log
maxretry = 3
findtime = 10m
bantime = 10m
EOF

### 構文チェック
fail2ban-client -t

### 設定の反映
systemctl reload fail2ban
```

チェック
```bash
### 実際のログファイルを見てマッチするリクエストの数を数えてくれる
fail2ban-regex /var/log/apache2/access.log /etc/fail2ban/filter.d/apache-404.conf
```

ブロックする様子
```bash
$ tail -f /var/log/fail2ban.log
2026-12-13 06:04:14,889 fail2ban.jail           [2699]: INFO    Jail 'apache-404' started
2026-12-13 06:04:21,160 fail2ban.filter         [2699]: INFO    [apache-404] Found xx - 2026-12-13 06:04:21
2026-12-13 06:04:21,545 fail2ban.filter         [2699]: INFO    [apache-404] Found xx - 2026-12-13 06:04:21
2026-12-13 06:04:21,921 fail2ban.filter         [2699]: INFO    [apache-404] Found xx - 2026-12-13 06:04:21
2026-12-13 06:04:22,090 fail2ban.actions        [2699]: NOTICE  [apache-404] Ban xx
```

解除の方法
```bash
# 指定のjailから解除
fail2ban-client set apache-404 unbanip <IP>

# 全jailから解除
fail2ban-client unban <IP>

# 全員解除
fail2ban-client unban --all
```

## フィルタ例
apache-badbots
```bash
tee -a /etc/fail2ban/jail.local <<'EOF'
[apache-badbots]
enabled = true
port = http,https
filter = apache-badbots
logpath = /var/log/apache2/access.log
maxretry = 1
bantime = 10m
EOF

### カスタムで対象のUAを追加
tee /etc/fail2ban/filter.d/apache-badbots.local <<'EOF'
[Definition]
badbotscustom = ZmEu|zgrab
EOF
```

特定のパスへのPOSTが連続で失敗したらブロック
```bash
tee /etc/fail2ban/filter.d/apache-login.conf <<'EOF'
[Definition]
failregex = ^<HOST> .* "POST /login\S* .*" (401|403|200) 
ignoreregex =
EOF

tee -a /etc/fail2ban/jail.local <<'EOF'
[apache-login]
enabled = true
port = http,https
filter = apache-login
logpath = /var/log/apache2/access.log
maxretry = 3
findtime = 10m
bantime = 10m
EOF

echo a > /var/www/html/login
systemctl reload fail2ban
```

パストラバーサルをブロック
```bash
tee /etc/fail2ban/filter.d/apache-attack.conf <<'EOF'
[Definition]
failregex = ^<HOST> .* "[A-Z]+ \S*(\.\./|%%2e%%2e|union(%%20|\+)select|<script|/etc/passwd|cmd\.exe)\S* .*" 
ignoreregex =
EOF

tee -a /etc/fail2ban/jail.local <<'EOF'
[apache-attack]
enabled = true
port = http,https
filter = apache-attack
logpath = /var/log/apache2/access.log
maxretry = 1
bantime = 10m
EOF
```

レートリミット (5分で10回)
```bash
tee /etc/fail2ban/filter.d/apache-flood.conf <<'EOF'
[Definition]
failregex = ^<HOST> .* "[A-Z]+ .*" \d+ 
ignoreregex =
EOF

tee -a /etc/fail2ban/jail.local <<'EOF'
[apache-flood]
enabled = true
port = http,https
filter = apache-flood
logpath = /var/log/apache2/access.log
maxretry = 10
findtime = 10s
bantime = 5m
EOF
```

## Links
- https://knowledge.sakura.ad.jp/7377/
