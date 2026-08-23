#!/usr/bin/env bash
# exec_always replays this on every i3 reload, hence the quit first.
# quit is asynchronous, so wait for the old process before the new bar races it.
set -uo pipefail

polybar-msg cmd quit &>/dev/null
pidwait -x polybar &>/dev/null

polybar main &>/tmp/polybar.log &
