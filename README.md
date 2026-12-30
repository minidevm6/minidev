# MiniDev for Claude Code

A tiny orange guy who sits in your terminal while Claude works.

![MiniDev in a terminal](assets/demo.gif)

- **Status line.** Three lines: him, the model and folder, and how full the context is. On Pro, Max and Ultra it also shows your 5-hour limit, when it resets, and your week. He gets more worried as they fill up.
- **Done notification.** A small pop when Claude finishes a turn. Off until you say yes.
- **Seven terminal shows.** `walk`, `spin`, `rain`, `boom`, `army`, `fire`, `ship`.

Bash and awk only. No installs, no network, nothing saved. Each file is short enough to read first.

## Install as a plugin

```
/plugin marketplace add minidevm6/minidev
/plugin install minidev@minidev
/minidev:setup
```

`/minidev:setup shades`, `heart` or `wizard` changes his look. `/minidev:setup off` takes him out of the status line. Setup asks before it turns on the done notification.

## Or by hand

```bash
curl -o ~/.claude/minidev.sh https://heyminidev.shop/minidev.sh
```

Then in Claude Code: `/statusline use this command: bash ~/.claude/minidev.sh`

## Just the shows

```bash
bash scripts/minidev-fx.sh fire wizard
```

Ctrl-C stops it.

## Tested on

macOS with the bash it ships with (3.2). It should work on Linux; if it doesn't, open an issue.

## Who made this

I make the real MiniDev, a small one that holds your laptop lid open: [heyminidev.shop](https://heyminidev.shop). The scripts are MIT. The character and name are not part of that license.

Fan made. Not made by or connected to Anthropic.
