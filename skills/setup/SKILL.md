---
name: setup
description: Put MiniDev in the Claude Code status line, change his look, or take him out. Use when the user asks to set up, dress up or remove MiniDev.
disable-model-invocation: true
---

Set up the MiniDev status line. The word after the command is the look: `classic` (default), `shades`, `heart`, or `off` to remove him.

1. Read `~/.claude/settings.json`. If it already has a `statusLine` that is not MiniDev, show it to the user and ask before replacing it.
2. Copy `${CLAUDE_PLUGIN_ROOT}/scripts/minidev.sh` to `~/.claude/minidev.sh`.
3. Set `statusLine` in `~/.claude/settings.json` to `{"type": "command", "command": "bash ~/.claude/minidev.sh LOOK"}` with the chosen look. Change nothing else in the file.
4. For `off`: remove that `statusLine` entry and delete `~/.claude/minidev.sh`.

Say what changed in one line.
