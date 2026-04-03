#!/bin/sh
current="$1"
n=1
for s in $(tmux list-sessions -F '#{session_created} #{session_name}' | sort -n | awk '{print $2}'); do
  if [ "$s" = "$current" ]; then
    printf '#[reverse] %d:%s #[noreverse]' "$n" "$s"
  else
    printf '  %d:%s ' "$n" "$s"
  fi
  n=$((n + 1))
done
