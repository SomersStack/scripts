#!/bin/bash
INPUT=$(cat)
TITLE=$(echo "$INPUT" | jq -r '.title // "Claude Code"')
MESSAGE=$(echo "$INPUT" | jq -r '.message // "Notification"')
PROJECT=$(echo "$INPUT" | jq -r '.cwd // ""' | xargs basename)
[ -n "$PROJECT" ] && TITLE="[$PROJECT] $TITLE"
curl -s -H "Title: $TITLE" -d "$MESSAGE" ntfy.sh/random-topic-name-here > /dev/null
