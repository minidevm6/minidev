---
name: setup
description: Put MiniDev in the Claude Code status line, turn on his done notification, change his look, or take him out. Use when the user asks to set up, dress up or remove MiniDev.
disable-model-invocation: true
---

Set up MiniDev. The word after the command is the look: `classic` (default), `shades`, `heart`, `wizard`, or `off` to remove him.

1. Read `~/.claude/settings.json`. If it already has a `statusLine` that is not MiniDev, show it to the user and ask before replacing it. If they say yes, first save that `statusLine` value as JSON to `~/.claude/minidev-previous-statusline.json`. If a copy is already there, keep it only if it is the same; otherwise ask which one to keep.
2. Copy `${CLAUDE_PLUGIN_ROOT}/scripts/minidev.sh` to `~/.claude/minidev.sh`.
3. Set `statusLine` in `~/.claude/settings.json` to `{"type": "command", "command": "bash ~/.claude/minidev.sh LOOK"}` with the chosen look. Change nothing else in the file.
4. Ask if they also want a notification and a small sound when Claude finishes. Only if they say yes: copy `${CLAUDE_PLUGIN_ROOT}/scripts/minidev-done.sh` to `~/.claude/minidev-done.sh` and add `{"hooks": [{"type": "command", "command": "bash ~/.claude/minidev-done.sh"}]}` to `hooks.Stop`, keeping every hook that is already there. Add `quiet` after the file name for no sound.
5. For `off`: remove that `statusLine` entry and the MiniDev entry in `hooks.Stop`, then delete `~/.claude/minidev.sh` and `~/.claude/minidev-done.sh`. If `~/.claude/minidev-previous-statusline.json` exists, put that value back as `statusLine` and delete the copy.

Say what changed in one line.
