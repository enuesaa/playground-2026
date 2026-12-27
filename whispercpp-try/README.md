# whisper.cpp

- 改めて

```bash
brew install whisper-cpp
cd ~/tmp
curl -LO https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-large-v3-turbo.bin
whisper-stream -m ggml-large-v3-turbo.bin -l ja --step 0
```
