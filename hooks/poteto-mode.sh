#!/usr/bin/env bash
# Keeps poteto-mode on for a Claude Code session, as a Custom Mode does in Cursor.
# Usage: poteto-mode.sh switch|remind|compacted, with the hook's JSON on stdin.
set -euo pipefail

hook_json="$(cat)"
[[ "$hook_json" =~ \"session_id\":\ *\"([A-Za-z0-9-]+)\" ]] || exit 0
# One empty file per session that has the mode on. A resumed session keeps its id.
mode_path="$CLAUDE_PLUGIN_DATA/poteto-mode/${BASH_REMATCH[1]}"

if [ "$1" = switch ]; then
	if [[ "$hook_json" =~ \"command_args\":\ *\"off\" ]]; then
		rm -f "$mode_path"
		echo "The user turned poteto-mode off. Stop following it, and ignore the skill text in this message."
	else
		mkdir -p "${mode_path%/*}"
		touch "$mode_path"
	fi
	exit 0
fi

[ -e "$mode_path" ] || exit 0
echo "poteto-mode is still on. If you have lost track of its rules, reread $CLAUDE_PLUGIN_ROOT/skills/poteto-mode/SKILL.md. A casual question needs no playbook."
if [ "$1" = compacted ]; then
	echo "The context was just compacted. Reread the current playbook and the todolist, or its .todo.md file, before you go on."
fi
