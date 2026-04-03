#!/bin/sh
# Usage: switch-session.sh <number|next|prev>
sessions=$(tmux list-sessions -F '#{session_created} #{session_name}' | sort -n | awk '{print $2}')
current=$(tmux display-message -p '#{session_name}')
count=$(echo "$sessions" | wc -l | tr -d ' ')

if [ "$1" = "next" ] || [ "$1" = "prev" ]; then
  i=1
  current_idx=0
  for s in $sessions; do
    if [ "$s" = "$current" ]; then
      current_idx=$i
    fi
    i=$((i + 1))
  done

  if [ "$1" = "next" ]; then
    target_idx=$(( (current_idx % count) + 1 ))
  else
    target_idx=$(( ((current_idx - 2 + count) % count) + 1 ))
  fi

  target=$(echo "$sessions" | sed -n "${target_idx}p")
else
  target=$(echo "$sessions" | sed -n "${1}p")
fi

if [ -n "$target" ]; then
  tmux switch-client -t "$target"
fi
