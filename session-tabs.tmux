#!/usr/bin/env bash
# tmux-tabs: Browser-style session tabs for tmux
# https://github.com/glasner/tmux-tabs

CURRENT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Read user options with defaults
get_option() {
  local option="$1"
  local default="$2"
  local value
  value=$(tmux show-option -gqv "$option")
  echo "${value:-$default}"
}

# Options
key_new=$(get_option "@tabs-key-new" "n")
key_kill=$(get_option "@tabs-key-kill" "q")
key_rename=$(get_option "@tabs-key-rename" "r")
key_next=$(get_option "@tabs-key-next" "S-Right")
key_prev=$(get_option "@tabs-key-prev" "S-Left")
position=$(get_option "@tabs-position" "bottom")
bg=$(get_option "@tabs-bg" "#333333")
fg=$(get_option "@tabs-fg" "white")

# Status bar style
tmux set -g status-position "$position"
tmux set -g status-style "bg=$bg,fg=$fg"

# Hide window list (sessions replace windows as the primary unit)
tmux set -g status-left ""
tmux set -g status-left-length 0
tmux set -g status-right "#($CURRENT_DIR/scripts/session-list.sh '#{session_name}') "
tmux set -g status-right-length 999
tmux set -g window-status-format ""
tmux set -g window-status-current-format ""

# Subtle pane borders
tmux set -g pane-border-style "fg=$bg"
tmux set -g pane-active-border-style "fg=$bg"

# Session management keybindings
tmux bind "$key_new" command-prompt -p "New session name:" "new-session -s '%%'"
tmux bind "$key_rename" command-prompt -I "#S" "rename-session -- '%%'"
tmux bind "$key_kill" if-shell \
  "[ \$(tmux list-sessions | wc -l) -gt 1 ]" \
  "run-shell 'tmux switch-client -n' ; run-shell 'tmux kill-session -t #{session_name}'" \
  "display 'Last session — use prefix+d to detach or exit to quit'"

# Switch sessions with Shift-arrow (no prefix needed)
tmux bind -n "$key_next" run-shell "$CURRENT_DIR/scripts/switch-session.sh next"
tmux bind -n "$key_prev" run-shell "$CURRENT_DIR/scripts/switch-session.sh prev"

# Switch sessions by number (prefix + 1-9)
for i in $(seq 1 9); do
  tmux bind "$i" run-shell "$CURRENT_DIR/scripts/switch-session.sh $i"
done

# Instant tab bar refresh on session create/close
tmux set-hook -g session-created 'refresh-client -S'
tmux set-hook -g session-closed 'refresh-client -S'
