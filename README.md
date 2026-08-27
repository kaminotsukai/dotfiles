# dotfiles

Personal scripts and shell config. Deliberately excludes anything
work/company-specific (paths, aliases, credentials for a specific employer) —
this repo is meant to be safe to make public.

## Install

```
./install.sh
```

This symlinks `bin/*` into `~/.local/bin`, and appends a `source` line for
each `zsh/*` file into the matching `~/.zshenv` / `~/.zprofile` / `~/.zshrc`
(it never overwrites those files, so machine-specific additions you make
locally — e.g. work config — are left alone).

## bin/

- `claude-sessions` — unified view of all Claude Code sessions (interactive + background/FleetView) on the machine. `claude-sessions --watch` for a live-updating view (default 60s interval, `-i <seconds>` to change). Requires `claude` CLI and Python 3 (stdlib only).

## zsh/

- `zshenv`, `zprofile`, `zshrc` — personal-only shell config (PATH setup for common personal tools, generic aliases, direnv/Kiro CLI integration). No company/work-specific env vars, aliases, or functions.
