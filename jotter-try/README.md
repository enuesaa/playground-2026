# jotter

- TUI で jupyter notebook を実行できる

## Commands
```bash
uv init --bare
uv add ipykernel
uv sync
source .venv/bin/activate

uv tool install jotter-tui
uvx --from jotter-tui jotter notebook.ipynb
```

## Links
- https://samox73.github.io/jotter/getting-started/first-notebook/
