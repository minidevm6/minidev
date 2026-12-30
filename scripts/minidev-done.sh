#!/bin/bash
# MiniDev tells you when Claude Code is done. Free. Mac and Linux.
# Claude Code runs this when it finishes a turn. It shows one notification and plays one short sound.
# It reads nothing, saves nothing and never goes online. Quiet mode: put the word quiet after it.
# The real one holds your laptop open: https://heyminidev.shop
# Fan made. Not made by or connected to Anthropic.

set -- "${1:-loud}" "he's done. come see what claude made" "claude finished. he wants a snack" "all done. come look" "done. he held it the whole time" "finished. his arms are tired"
mode=$1; shift
shift $((RANDOM % $#)); say=$1
if command -v osascript >/dev/null; then
  osascript -e "display notification \"$say\" with title \"MiniDev\"" >/dev/null 2>&1
  [ "$mode" = quiet ] || afplay -v 0.4 /System/Library/Sounds/Pop.aiff >/dev/null 2>&1 &
elif command -v notify-send >/dev/null; then
  notify-send "MiniDev" "$say" >/dev/null 2>&1
else
  [ "$mode" = quiet ] || printf '\a' >/dev/tty 2>/dev/null
fi
exit 0
