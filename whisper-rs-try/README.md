# whisper-rs

- whisper.cpp の rust バインディング
- whisper.cpp の実装を持っているっぽい。モデルの管理とかそういうのは whisper.cpp と同じ

```bash
### 録音
rec -r 16000 -c 1 -b 16 voice.wav

### 文字列へ
cargo run --release
```

## Links
- https://crates.io/crates/whisper-rs
