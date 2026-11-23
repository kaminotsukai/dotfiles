## インストール

```
./install.sh
```

これにより `Brewfile` に列挙されたパッケージが `brew bundle` でインストールされ
（`brew` が無い場合はスキップ）、`bin/*` が `~/.local/bin` にシンボリックリンクされ、
`zsh/*` の各ファイルを読み込む `source` 行が対応する
`~/.zshenv` / `~/.zprofile` / `~/.zshrc` に追記されます
（これらのファイル自体は上書きしないので、ローカルで追加した
マシン固有の設定 — 例えば仕事用の設定など — はそのまま残ります）。

## Brewfile

Homebrew パッケージを列挙するための場所です。`install.sh` から `brew bundle` で自動インストールされます。

## bin/

- `claude-sessions` — マシン上のすべての Claude Code セッション（対話型 + バックグラウンド/FleetView）を統一表示するツール。`claude-sessions --watch` でライブ更新表示（デフォルト60秒間隔、`-i <seconds>` で変更可能）。`claude` CLI と Python 3（標準ライブラリのみ）が必要です。
- `mcp-scopes` — Claude Code の MCP サーバーをスコープ別（user / local / project）に一覧表示するツール。`mcp-scopes -s` で claude.ai コネクタと接続状態も表示（`claude mcp list` を実行）。`zsh`・`jq`・`claude` CLI が必要です。

## zsh/

- `zshenv`, `zprofile`, `zshrc` — 個人用のシェル設定（個人ツール向けの PATH 設定、汎用エイリアス、direnv/Kiro CLI 連携）
