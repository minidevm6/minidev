#!/bin/bash
# MiniDev for Claude Code: a tiny orange guy in your status line. Free.
# He shows the model, the folder, how full the context is, and on Pro, Max and Ultra how much of your
# 5-hour and weekly limits is gone. Nothing leaves your computer.
# Looks: add a word after the file name: classic, shades, heart or wizard.
# The real one that holds your laptop open: https://heyminidev.shop
# Fan made. Not made by or connected to Anthropic.

look=${1:-classic}
j=$(tr -d '\n\r')
model=$(printf '%s' "$j" | sed -n 's/.*"display_name" *: *"\([^"]*\)".*/\1/p')
dir=$(printf '%s' "$j" | sed -n 's/.*"current_dir" *: *"\([^"]*\)".*/\1/p')
dir=${dir##*/}; dir=${dir##*\\}
full=$(printf '%s' "$j" | grep -o '"context_window" *:.*' | grep -o '"used_percentage" *: *[0-9]*' | head -1 | grep -o '[0-9]*$')
full=${full:-0}

# One limit window: "five_hour" or "seven_day". Prints the percent and when it resets, or nothing.
win() { printf '%s' "$j" | grep -o "\"$1\" *: *{[^}]*}" | head -1 | sed -n "s/.*\"$2\" *: *\([0-9][0-9]*\).*/\1/p"; }
five=$(win five_hour used_percentage); week=$(win seven_day used_percentage); at=$(win five_hour resets_at)
back=; [ -n "$at" ] && back=$(date -r "$at" +%I:%M 2>/dev/null || date -d "@$at" +%I:%M 2>/dev/null); back=${back#0}
limits="${five:+, 5h limit $five%${back:+ (resets $back)}}${week:+, week $week%}"

if   [ "${five:-0}" -ge 90 ]; then set -- "save some for later" "he can see the wall from here" "break at ${back:-the reset}, he says"
elif [ "${week:-0}" -ge 90 ]; then set -- "long week" "he's rationing"
elif [ "$full" -ge 85 ]; then set -- "he can't fit much more" "/compact, please" "he's standing on boxes in here"
elif [ "$full" -ge 60 ]; then set -- "getting cozy in here" "he's still holding it" "lots on his mind"
else set -- "he's working" "don't close the lid" "one more prompt" "he's got it" "two inches tall, runs the place"
fi
n=$(( $(date +%s) / 45 % $# + 1 )); say=${!n}
eye=▀; [ $(( $(date +%s) % 6 )) -eq 0 ] && eye=█   # he blinks

p=$'\033[38;2;139;92;214m'; r=$'\033[0m'; o=$'\033[38;2;242;104;26m'; dim=$'\033[2m'; b=$'\033[1m'
case $look in
  shades) k=$'\033[48;2;20;20;20m'; top="$r ${o}█${k}▀▀▀▀▀▀▀${r}${o}█ " ;;
  heart)  k=$'\033[48;2;214;32;60m'; top="$r ${o}██${k}▀${r}${o}███${k}▀${r}${o}██ " ;;
  *)      top="$r ${o}██${eye}███${eye}██ " ;;
esac
[ "$look" = wizard ] && printf '%s\n' "$r   ${p}▄▄█▄▄$r"
printf '%s\n' "$top$r  $b$say$r"
printf '%s\n' "$r${o}▀█████████▀$r  $model${dir:+ in $dir}"
printf '%s\n' "$r ${o}█ █   █ █ $r  $dim$full% full$limits$r"
