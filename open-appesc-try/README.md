# open-appsec

- WAF
- 対応OS / Nginx のバージョンが限られているので導入の際は検討した方がいい
- Community Edition のセルフホストは無料
  - https://www.openappsec.io/pricing
- `/etc/nginx/nginx.conf` の先頭に `load_module /usr/lib/nginx/modules/ngx_cp_attachment_module.so;` が記載される
  - https://docs.openappsec.io/deployment-and-upgrade/load-the-attachment-in-proxy-configuration

## Commands
```bash
apt update
apt install -y nginx

wget https://downloads.openappsec.io/open-appsec-install && chmod +x open-appsec-install
./open-appsec-install --auto

systemctl restart nginx
open-appsec-ctl --list-policies
```

## Links
- https://docs.openappsec.io/getting-started/start-with-linux/install-open-appsec-for-linux
