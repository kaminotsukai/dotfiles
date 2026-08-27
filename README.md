# dotfiles

Personal scripts, symlinked into `~/.local/bin`.

## Install

```
./install.sh
```

## bin/

- `claude-sessions` — unified view of all Claude Code sessions (interactive + background/FleetView) on the machine. `claude-sessions --watch` for a live-updating view (default 60s interval, `-i <seconds>` to change). Requires `claude` CLI and Python 3 (stdlib only).
