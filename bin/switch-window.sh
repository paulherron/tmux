#!/usr/bin/env bash
# Fuzzy-pick a window in the current session and switch to it. Run from a
# display-popup (prefix g), so fzf draws inside the popup.

PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

# The directory column makes windows findable by project even when their name
# is just the running command (e.g. "zsh").
choice=$(
  tmux list-windows -F $'#{window_id}\t#{window_index}: #{window_name}\t#{b:pane_current_path}#{?window_active,  (current),}' |
    fzf --delimiter=$'\t' --with-nth=2.. \
      --reverse --no-sort --prompt='window> '
) || exit 0

tmux select-window -t "${choice%%$'\t'*}"
