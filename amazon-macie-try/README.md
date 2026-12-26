# Amazon Macie

- AWSアカウント内の機密データを検出してくれる
- どちらかというとS3寄り。
- パブリックなS3バケットの検出等もできる
- 機密データの検出には「ジョブ」の設定が必要らしい
  - 毎日毎週実行するようスケジューリングできる
  - これとは別に 機密データ自動検出 
- 予防的統制モニタリングという機能もあるらしい
- 発見された情報は CSPM へ連携可能
- 結果の保存に S3 Bucket と KMS Key が必要
- 料金は思ったより安そう。小規模なAWSアカウントであれば数ドル程度では？大規模ではわからない
  - https://aws.amazon.com/jp/macie/pricing/

## Links
- https://qiita.com/Masayuki-Goto/items/2138f2ff142ce8eee0e4
