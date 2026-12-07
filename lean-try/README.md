# Lean

- 証明用のプログラミング言語
- elan とも呼ぶらしい？
- 思ったより特別感はない。普通の言語に思える
  - ただ実際の証明的なコードをみるとちょっと解読というか理解が難しそう
  - https://zenn.dev/jun1013/articles/a491b2f42afe0a
  - https://lean-ja.github.io/lean-by-example/Tactic/WithReducible.html
- Mathlib というライブラリが使えるらしい

```bash
### Install
brew install elan-init
elan default stable

### Create Project
lake new hello
cd hello

### build
lake build
lake exe hello
```

## Links
- https://lean-lang.org/
