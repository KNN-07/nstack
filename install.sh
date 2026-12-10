#!/usr/bin/env bash
# Install nstack skills into one or more harness skill folders.
#
#   ./install.sh                 install into every harness found (Claude Code, Codex, Cursor)
#   ./install.sh claude codex    install into the named harnesses
#   ./install.sh --to <dir>      install into any folder that holds skills
#   ./install.sh --force ...     replace same-named skills that nstack did not install
#
# Folders: claude ~/.claude/skills, codex ~/.agents/skills, cursor ~/.cursor/skills.
# Codex releases before ~/.agents/skills read ~/.codex/skills: use --to for those.
# A skill folder that exists without nstack's marker (for example tstack's
# babysit-pr) is skipped unless --force is given.
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)/skills"
home="${NSTACK_HOME:-$HOME}"
force=0
targets=()

dir_for() {
	case "$1" in
		claude) printf '%s/.claude/skills' "$home" ;;
		codex) printf '%s/.agents/skills' "$home" ;;
		cursor) printf '%s/.cursor/skills' "$home" ;;
	esac
}

while [ "$#" -gt 0 ]; do
	case "$1" in
		--force) force=1 ;;
		--to) shift; targets+=("$1") ;;
		claude|codex|cursor) targets+=("$(dir_for "$1")") ;;
		-h|--help) sed -n '2,12p' "$0"; exit 0 ;;
		*) printf 'unknown argument: %s\n' "$1" >&2; exit 2 ;;
	esac
	shift
done

if [ "${#targets[@]}" -eq 0 ]; then
	[ -d "$home/.claude" ] && targets+=("$(dir_for claude)")
	{ [ -d "$home/.codex" ] || [ -d "$home/.agents" ]; } && targets+=("$(dir_for codex)")
	[ -d "$home/.cursor" ] && targets+=("$(dir_for cursor)")
fi
if [ "${#targets[@]}" -eq 0 ]; then
	printf 'no harness folder found. Name one (claude, codex, cursor) or use --to <dir>.\n' >&2
	exit 1
fi

for dest in "${targets[@]}"; do
	mkdir -p "$dest"
	installed=0
	skipped=()
	for skill in "$src"/*/; do
		name="$(basename "$skill")"
		out="$dest/$name"
		if [ -e "$out" ] && [ ! -e "$out/.nstack" ] && [ "$force" -eq 0 ]; then
			skipped+=("$name")
			continue
		fi
		rm -rf "$out"
		cp -R "$skill" "$out"
		touch "$out/.nstack"
		installed=$((installed + 1))
	done
	chmod +x "$dest/babysit-pr/scripts/pr-wait" "$dest/show-me-your-work/scripts/log.sh" \
		"$dest/worktree-cleanup/scripts/worktree-audit.sh" 2>/dev/null || true
	printf '%s: installed %d skills\n' "$dest" "$installed"
	if [ "${#skipped[@]}" -gt 0 ]; then
		printf '  skipped (not installed by nstack, use --force to replace): %s\n' "${skipped[*]}"
	fi
done

# An earlier nstack install in Codex's old folder would show every skill twice.
old="$home/.codex/skills"
if [ -d "$old" ] && ls "$old"/*/.nstack >/dev/null 2>&1; then
	case " ${targets[*]} " in *" $old "*) ;; *)
		printf 'note: %s still holds an older nstack install. Remove those folders if your Codex reads ~/.agents/skills.\n' "$old" ;;
	esac
fi

printf 'next: ask your agent to run /nstack-setup, then use /nstack on a task.\n'
