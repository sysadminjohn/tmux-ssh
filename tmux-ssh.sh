#!/usr/bin/env bash

SESSION="lab"
WINDOW="nodes"
USER="fedora"

# Edit this list however you want
HOSTS=(
  "192.168.122.183"
  "192.168.122.149"
  "192.168.122.32"
  "192.168.122.223"
  "192.168.122.139"
)

# 1. Create a new detached session with one window
tmux new-session -d -s "$SESSION" -n "$WINDOW"

# 2. Create enough panes for all hosts
# We already have pane 0, so create N-1 more, stacked vertically
for ((i = 1; i < ${#HOSTS[@]}; i++)); do
    tmux split-window -v -t "$SESSION:$WINDOW"
    tmux select-layout -t "$SESSION:$WINDOW" even-vertical
done

# 3. Pre-type ssh commands into each pane (not executed yet)
for ((i = 0; i < ${#HOSTS[@]}; i++)); do
    tmux send-keys -t "$SESSION:$WINDOW".$i "ssh $USER@${HOSTS[$i]}"
done

# If you want them to auto-connect immediately instead of just sitting there waiting:
# for ((i = 0; i < ${#HOSTS[@]}; i++)); do
#     tmux send-keys -t "$SESSION:$WINDOW".$i "ssh $USER@${HOSTS[$i]}" C-m
# done

# 4. Put cursor on first pane
tmux select-pane -t "$SESSION:$WINDOW".0

# 5. Attach
tmux attach-session -t "$SESSION"

