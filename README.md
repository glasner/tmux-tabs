# tmux-tabs

Browser-style session tabs for tmux. Replaces the window list with a clean tab bar showing all sessions, with instant updates on create/close.

![status bar showing numbered session tabs](https://via.placeholder.com/600x30?text=1:main++%5B2:api%5D++3:notes)

## Features

- Session tab bar with numbered tabs and active highlight
- `prefix+n` — new session
- `prefix+q` — close current session (switches to next first)
- `prefix+r` — rename session
- `Shift+←/→` — switch sessions (no prefix needed)
- `prefix+1-9` — jump to session by number
- Instant tab bar updates (no polling delay)

## Install

### With [TPM](https://github.com/tmux-plugins/tpm)

Add to `~/.tmux.conf`:

```bash
set -g @plugin 'glasner/tmux-tabs'
```

Then `prefix+I` to install.

### Manual

```bash
git clone https://github.com/glasner/tmux-tabs ~/clone/path
```

Add to `~/.tmux.conf`:

```bash
run-shell ~/clone/path/session-tabs.tmux
```

Reload: `tmux source-file ~/.tmux.conf`

## Options

All options are set in `~/.tmux.conf` **before** the plugin loads:

```bash
# Keybindings (defaults shown)
set -g @tabs-key-new "n"       # prefix+n: new session
set -g @tabs-key-kill "q"      # prefix+q: close session
set -g @tabs-key-rename "r"    # prefix+r: rename session
set -g @tabs-key-next "S-Right"  # Shift+Right: next session
set -g @tabs-key-prev "S-Left"   # Shift+Left: prev session

# Appearance
set -g @tabs-position "bottom"   # bottom or top
set -g @tabs-bg "#333333"        # tab bar background
set -g @tabs-fg "white"          # tab bar foreground
```

## How it works

Sessions are ordered by creation time. The active session is shown with reverse video. The tab bar uses tmux hooks (`session-created`, `session-closed`) for instant updates instead of relying on `status-interval` polling.

## License

MIT
