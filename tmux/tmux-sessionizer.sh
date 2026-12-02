#!/usr/bin/env bash

# Adapted from:
#   https://github.com/ThePrimeagen/.dotfiles/blob/master/bin/.local/scripts/tmux-sessionizer
#
# Usage:
#   $ tmux-sessionizer.sh [directory]
#   $ tmux-sessionizer.sh
#
# Description:
#   A script to create a new tmux session either by passing in a directory or
#   selecting one with fzf.
#
#   For ease of use, symlink this script to a directory in your PATH, e.g.:
#
#   $ ln -s ~/path/to/tmux-sessionizer ~/.local/bin/tmux-sessionizer
#
#   Then you can simply run with `tmux-sessionizer`
#
#  Effects:
#   - prompted with fzf menu to select the target directory if not passed in
#   - a new tmux session will be created with the truncated path as the name

declare -a TARGETS=(
  "$HOME"
  "$HOME/coding"
  "$HOME/Desktop/"
)
SEARCH_DIRS=()

for dir in "${TARGETS[@]}"; do
  if [[ -d "$dir" ]]; then
    SEARCH_DIRS+=("$dir")
  fi
done

if [[ $# -eq 1 ]]; then
  selected=$1
else
  # if no directory is passed in, use fzf to select one
  # NOTE: change the directories to search in the find command as you wish
  selected=$(find "${SEARCH_DIRS[@]}" -mindepth 0 -maxdepth 2 \
    -type d -name '.*' -prune -o -type d -print |
    sort -u |
    FZF_TMUX=1 fzf)
fi

# exit if no directory is selected from fzf
if [[ -z $selected ]]; then
  exit 0
fi

selected_name=$(basename "$selected" | tr . _)
tmux_running=$(pgrep tmux)

# create new session if not in tmux
if [[ -z $TMUX ]] && [[ -z $tmux_running ]]; then
  tmux new-session -s "$selected_name" -c "$selected"
  exit 0
fi

# create new session if name doesn't exist
if ! tmux has-session -t="$selected_name" 2>/dev/null; then
  tmux new-session -ds "$selected_name" -c "$selected"
fi

if [[ -n $TMUX ]]; then
  tmux switch-client -t "$selected_name"
else
  # if running outside of tmux, attach to the new session
  tmux attach-session -t "$selected_name"
fi
