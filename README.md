# startmux

> tmux + AI = Swarm. One command, 6 AI agents, zero framework.

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that turns tmux into a multi-AI agent workstation. Create a 6-pane layout with Claude, Codex, and Gemini agents that can sense, communicate, and rescue each other — no framework needed.

## What It Does

```
┌──────────┬──────────┬──────────┐
│ Claude-1 │ Claude-2 │ Claude-3 │
│  Main    │  Review  │ Research │
├──────────┼──────────┼──────────┤
│  Codex   │  Gemini  │  Shell   │
│ Refactor │ Explore  │ Free     │
└──────────┴──────────┴──────────┘
```

**Core capabilities:**

- **One-click setup** — `/startmux` creates a 6-pane agent workstation
- **Cross-pane sensing** — Read any terminal's output via `capture-pane`
- **Remote control** — Send keys/commands to any pane via `send-keys`
- **Auto-rescue** — Detect stuck prompts `(y/n)` and auto-respond
- **Swarm inspection** — Batch scan all terminals, log output, broadcast commands
- **Safety-first** — Always read before write, never blind-send destructive commands

## Quick Start

### Install

```bash
# Clone to Claude Code skills directory
git clone https://github.com/yangliu2060/startmux.git ~/.claude/skills/startmux
```

### Usage

In Claude Code, type:

```
/startmux
```

Then attach from another terminal:

```bash
tmux a -t agents
```

### Other Triggers

- `/startmux myproject` — Custom session name
- `/startmux myproject /path/to/dir` — Custom session + project directory
- Chinese: `启动tmux工作台` / `蜂群协作` / `tmux救援`

## Key Commands

### Read a pane's output
```bash
tmux capture-pane -t agents:0.1 -p -S -120
```

### Send a command to a pane
```bash
tmux send-keys -t agents:0.1 "y" Enter
```

### Swarm inspection (scan all panes)
```bash
for w in $(tmux list-windows -a -F '#S:#I'); do
  tmux capture-pane -t "$w" -p -S -80 | sed "s/^/[$w] /";
done
```

### Auto-rescue stuck prompts
```bash
target="agents:0.1"
tmux capture-pane -t "$target" -p -S -50 | grep -qi "(y/n)" && \
  tmux send-keys -t "$target" "y" Enter
```

### Broadcast to all panes
```bash
tmux set-window-option synchronize-panes on
# ... send command ...
tmux set-window-option synchronize-panes off  # MUST disable after!
```

## Safety Rules

| Rule | Description |
|------|-------------|
| **MUST** | `capture-pane` before `send-keys` — always read before write |
| **MUST** | Use absolute addressing `<session>:<window>.<pane>` |
| **SHOULD** | Grep for keywords `(y/n)`, `password` before auto-responding |
| **SHOULD** | Enable `pipe-pane` for long tasks to keep audit logs |
| **NEVER** | Blind-send `kill-server`, `rm -rf`, or `Ctrl+C` to unknown panes |

## File Structure

```
startmux/
├── SKILL.md                    # Main skill definition (Claude Code reads this)
├── README.md                   # This file
├── install.sh                  # One-line installer
└── references/
    ├── index.md                # Reference navigation
    ├── getting_started.md      # Core terminology & quickstart
    ├── api.md                  # tmux command reference
    ├── examples.md             # Swarm scripts & long examples
    └── troubleshooting.md      # Common issues & fixes
```

## Requirements

- tmux >= 2.6
- Claude Code CLI
- (Optional) Codex CLI, Gemini CLI for multi-AI setup

## License

MIT
