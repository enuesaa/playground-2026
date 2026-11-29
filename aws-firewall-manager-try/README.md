# AWS Firewall Manager

- AWS WAF や Security Group の設定を一元管理できる
- 委任アカウントを設定が必要
  - Organization レベルで一元管理するものという意味
- 修復も行える
  - 行えるというか AWS Config ベース
  - だから前提として AWS Config の設定は必要
  - Firewall Manager で何かすると AWS Config のルールや作られるイメージ
- Application lists や Protocol lists は Network Firewall で使うらしい。
  - というか知らない間にリソースができてた
- SG で試してみた。
  - Primary (テンプレ) となる SG を一つ作る
  - それが各AWSアカウントに配布（設定内容のコピペ）される。
    - Primary を変えるとこっちも時間差で変わるイメージ。ざっくり数分後レベルへ反映されそう
  - で、その Primary の設定内容から外れた SG を使っている EC2 があったら検知され、Primary (のコピー) に取り替えられる

## Links
- https://pages.awscloud.com/rs/112-TZM-766/images/202206_AWS_Black_Belt_AWS_FirewallManager_For_AWS_WAF.pdf
- https://speakerdeck.com/nrinetcom/aws-firewall-managerwoxiao-guo-de-nihuo-yong-sita-marutiakauntoguan-li-fang-fa
- https://dev.classmethod.jp/articles/manage-security-group-by-firewall-manager/
