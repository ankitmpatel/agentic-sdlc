#!/bin/bash
# Claude Code PreToolUse hook for Edit and Write: blocks changes to versioned
# specs (*-vX.Y.md, .yaml, .yml) whose status is Approved or Superseded.
# Exit 2 blocks the call and shows stderr to the agent. Exit 0 allows it.
# If the call can't be read, it is allowed. Shell commands are not covered.
# Bash 3.2, no other dependencies (ADR-001). Managed by the framework installer.

input="$(cat)"

path_re='"file_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'
[[ "$input" =~ $path_re ]] || exit 0
file="${BASH_REMATCH[1]}"
file="${file//\\\"/\"}"
file="${file//\\\\/\\}"

name_re='-v[0-9]+\.[0-9]+\.(md|yaml|yml)$'
[[ "$file" =~ $name_re ]] || exit 0
[ -f "$file" ] || exit 0

# Markdown specs have "status:" in the header; YAML contracts have it in the first comment.
status="$(head -20 "$file" | grep -oE '(^|\| *)status:[[:space:]]*(Approved|Superseded)([[:space:]]|$)' | head -1 | grep -oE 'Approved|Superseded')"
[ -n "$status" ] || exit 0

# The one allowed change: Approved → Superseded, and nothing else.
old_re='"old_string"[[:space:]]*:[[:space:]]*"status: Approved"'
new_re='"new_string"[[:space:]]*:[[:space:]]*"status: Superseded"'
all_re='"replace_all"[[:space:]]*:[[:space:]]*true'
if [ "$status" = "Approved" ] && [[ "$input" =~ $old_re ]] && [[ "$input" =~ $new_re ]] && ! [[ "$input" =~ $all_re ]]; then
    exit 0
fi

cat >&2 <<MSG
Blocked: $file has status $status, so it is frozen (AGENTS.md §4).
To change it, copy it to the next version, set the copy to Draft with "supersedes:", and edit the copy.
The only edit allowed here is replacing exactly "status: Approved" with "status: Superseded".
Do not work around this with a shell command. If the change is urgent, ask the human.
MSG
exit 2
