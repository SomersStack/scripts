# Claude Code Notification Hooks

Hooks that play a sound and send a push notification (via [ntfy](https://ntfy.sh)) when Claude Code needs attention.

## What they do

| Event | Sound | Push notification |
|---|---|---|
| **AskUserQuestion** | Blow | "[project] Question" |
| **Notification** | Hero | Forwards title & message |
| **Stop** | Hero | "[project] Claude has finished working" |

## Prerequisites

- macOS (uses `afplay` for sounds)
- `jq` installed (`brew install jq`)
- `curl` installed (included with macOS)

## Install

1. Copy `notify.sh` into your global Claude directory and make it executable:

```bash
mkdir -p ~/.claude
cp claude/hooks/notify.sh ~/.claude/notify.sh
chmod +x ~/.claude/notify.sh
```

2. Copy the hooks config into your `~/.claude/settings.json`. If you already have a settings file, manually merge the `"hooks"` key from `hooks.json` into it:

```bash
cp claude/hooks/hooks.json ~/.claude/settings.json
```

3. (Optional) Change the ntfy topic. The hooks use the topic `random-topic-name-here` — replace it in both `~/.claude/settings.json` and `~/.claude/notify.sh` if you want your own private channel:

```bash
# Pick a new random topic
NEW_TOPIC="my-secret-topic-$(openssl rand -hex 4)"

# Update both files
sed -i '' "s/random-topic-name-here/$NEW_TOPIC/g" ~/.claude/settings.json
sed -i '' "s/random-topic-name-here/$NEW_TOPIC/g" ~/.claude/notify.sh
```

4. Subscribe to your ntfy topic on your phone or browser at `https://ntfy.sh/random-topic-name-here` (or your custom topic).

5. Restart Claude Code for the hooks to take effect.
