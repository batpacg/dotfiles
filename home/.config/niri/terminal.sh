#!/usr/bin/env bash

term_win_id="$(
	niri msg -j windows |
		jq 'first(.. | objects | select(.app_id == "com.mitchellh.ghostty") | .id)'
)"

if [ -n "$term_win_id" ]; then
	niri msg action focus-window --id "$term_win_id"
else
	env GTK_IM_MODULE=simple ghostty --gtk-single-instance=true
fi
