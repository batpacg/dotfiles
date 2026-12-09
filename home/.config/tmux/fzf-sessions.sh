#!/usr/bin/env bash

# Breaks the script! fzf returns an exit code != 0 when printing the query.
# set -euo pipefail

# Use fzf to select an existing session to switch.
# If you accept a query with no respective session name, create a new session
# using the query as the session name and switch to it immediately.

query_id=":"
accept_action="transform:[ -z {} ] && echo 'print($query_id{q})+accept' || echo accept"

selection="$(
	tmux \
		list-sessions \
		-F "#{session_name}: #{session_stack}" \
		-f "#{!=:$(tmux display -p -F "#{session_name}"),#{session_name}}" |
		fzf --reverse \
			--footer "No selection creates a session." \
			--delimiter ':' \
			--accept-nth=1 \
			--bind enter:"$accept_action" \
			--bind ctrl-m:"$accept_action" \
			--prompt 'Session Name » ' \
			"$@"
)"

selection_query_id="${selection:0:1}"
if [ "$selection_query_id" == "$query_id" ]; then
	selection_query="${selection:1}"
	tmux new-session -d -s "$selection_query"
	tmux switch-client -t "$selection_query"
else
	tmux switch-client -t "$selection"
fi
