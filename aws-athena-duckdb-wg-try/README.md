# AWS Athena DuckDB WorkGroup

- Athena に DuckDB の WorkGroup ができてた。
- プレビュー中
- duckdb の SQL が使えるっぽい

## Commands
```bash
### 検証用の適当なデータを作成。ローカルで
duckdb -c "COPY (SELECT i AS id, 'user_' || i AS name, (random() * 1000)::INT AS amount, DATE '2026-01-01' + (i % 365)::INT AS created_on FROM range(1000000) t(i)) TO 'sample.parquet' (FORMAT parquet)"
aws s3 cp sample.parquet s3://<bucket>/athena-duckdb/sample/sample.parquet

### Athena にて DuckDB の WorkGroup を作成。
### そしてそれを選んで下記のSQLを実行する。
CREATE SCHEMA duckdb_try;
CREATE TABLE duckdb_try.sample (id bigint, name varchar, amount int, created_on date) WITH (type = 'HIVE', format = 'parquet', location = 's3://<bucket>/athena-duckdb/sample/');

### DuckDB の SQL を実行
SELECT count(*), sum(amount), min(created_on), max(created_on) FROM duckdb_try.sample;
```

## Links
- https://aws.amazon.com/about-aws/whats-new/2026/12/amazon-athena-now-powered-by-duckdb/
- https://docs.aws.amazon.com/athena/latest/ug/use-duckdb.html
