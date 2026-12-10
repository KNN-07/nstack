#!/usr/bin/env bash
# Read-only worktree audit. Classifies every git worktree of a repo by size,
# age, merge state, uncommitted work, push state, PR state and recent git
# activity, then suggests a bucket. Never deletes anything.
#
# Usage: worktree-audit.sh [-b|--base <ref>] [-r|--recent-days <n>] [repo-path]
#   repo-path defaults to the current repo.
#   -b sets the ref the MERGED column checks against. Default: origin/HEAD,
#      then origin/main, then origin/master.
#   -r sets how many days of git activity count as "in use" (default 3).
# Needs git and bash (Git Bash on Windows). Uses gh for PR state when present.
set -u

base=""
recent_days=3
while [ $# -gt 0 ]; do
	case "$1" in
	-b|--base) [ $# -ge 2 ] || { echo "error: $1 needs a ref" >&2; exit 2; }; base="$2"; shift 2 ;;
	-r|--recent-days) [ $# -ge 2 ] || { echo "error: $1 needs a number" >&2; exit 2; }; recent_days="$2"; shift 2 ;;
	-h|--help) sed -n '2,/^set -u/p' "$0" | sed '$d; s/^# \{0,1\}//'; exit 0 ;;
	-*) echo "error: unknown option: $1" >&2; exit 2 ;;
	*) break ;;
	esac
done

repo="${1:-$(git rev-parse --show-toplevel 2>/dev/null)}"
[ -z "$repo" ] && { echo "error: not in a git repo; pass a repo path" >&2; exit 1; }
cd "$repo" || exit 1
git rev-parse --git-dir >/dev/null 2>&1 || { echo "error: not a git repo: $repo" >&2; exit 1; }

# The first entry is the main worktree; every other entry is a candidate.
main_wt=$(git worktree list --porcelain | awk '/^worktree /{sub(/^worktree /, ""); print; exit}')

if [ -z "$base" ]; then
	for cand in "$(git symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null)" origin/main origin/master; do
		[ -n "$cand" ] && git rev-parse --verify --quiet "$cand^{commit}" >/dev/null && { base="$cand"; break; }
	done
	[ -z "$base" ] && { echo "error: no base ref (origin/HEAD, origin/main, origin/master all missing); pass -b <ref>" >&2; exit 1; }
	echo "warn: no -b given; MERGED checks against $base" >&2
fi
case "$base" in
origin/*) git fetch origin "+refs/heads/${base#origin/}:refs/remotes/$base" --quiet 2>/dev/null \
	|| echo "warn: could not fetch $base; MERGED may be stale" >&2 ;;
esac
git rev-parse --verify --quiet "$base^{commit}" >/dev/null 2>&1 || { echo "error: base ref not found: $base" >&2; exit 1; }

# GNU stat (Linux, Git Bash) and BSD stat (macOS) take different flags.
if stat -c %Y / >/dev/null 2>&1; then mtime() { stat -c %Y "$1" 2>/dev/null || echo 0; }
else mtime() { stat -f %m "$1" 2>/dev/null || echo 0; }; fi

# PR state by branch, fetched once: "<branch>\t#<n>/<state>". Empty without gh.
prs=$(mktemp)
if command -v gh >/dev/null 2>&1; then
	gh pr list --author "@me" --state all --limit 1000 --json number,state,headRefName \
		--jq '.[] | "\(.headRefName)\t#\(.number)/\(.state | ascii_downcase)"' > "$prs" 2>/dev/null || : > "$prs"
fi

now=$(date +%s)
echo "# base: $base  recent: ${recent_days}d"
printf "SIZE\tAGE\tMERGED\tDIRTY\tREMOTE\tPR\tLAST_GIT\tBUCKET\tWORKTREE\n"

git worktree list --porcelain | awk '/^worktree /{sub(/^worktree /, ""); print}' | while IFS= read -r wt; do
	[ "$wt" = "$main_wt" ] && continue
	if [ ! -d "$wt" ]; then
		printf "0\t?\t?\t?\t?\t-\t-\tprunable\t%s\n" "$wt"
		continue
	fi

	size=$(du -sh "$wt" 2>/dev/null | awk '{print $1}')
	head=$(git -C "$wt" rev-parse HEAD 2>/dev/null)
	head_ts=$(git -C "$wt" log -1 --format='%ct' HEAD 2>/dev/null || echo 0)
	age=$([ "$head_ts" -gt 0 ] 2>/dev/null && echo "$(( (now - head_ts) / 86400 ))d" || echo "?")

	# Squash merges are not ancestors of the base, so PR state is the stronger signal.
	git merge-base --is-ancestor "$head" "$base" 2>/dev/null && merged=YES || merged=no

	# Tracked edits are real work in progress; untracked files are scratch.
	porcelain=$(git -C "$wt" status --porcelain 2>/dev/null)
	if [ -z "$porcelain" ]; then dirty=clean
	elif printf '%s\n' "$porcelain" | grep -qv '^??'; then
		dirty="wip:$(printf '%s\n' "$porcelain" | grep -cv '^??')"
	else dirty="scratch:$(printf '%s\n' "$porcelain" | grep -c '^??')"; fi

	branch=$(git -C "$wt" symbolic-ref --quiet --short HEAD 2>/dev/null || echo "")
	if [ -z "$branch" ]; then remote=detached
	elif git -C "$wt" show-ref --verify --quiet "refs/remotes/origin/$branch"; then
		[ "$(git -C "$wt" rev-parse "origin/$branch" 2>/dev/null)" = "$head" ] \
			&& remote=pushed \
			|| remote="ahead$(git -C "$wt" rev-list --count "origin/$branch..HEAD" 2>/dev/null)"
	else remote=no-remote; fi

	pr="-"
	[ -n "$branch" ] && pr=$(awk -F'\t' -v b="$branch" '$1==b {print $2; exit}' "$prs")
	[ -z "$pr" ] && pr="-"

	# Recent git activity: the newest of this worktree's index and HEAD files.
	# Agents run git status, add and commit constantly, so these move while a
	# worktree is in use. It is a hint, not proof: check with the user too.
	last_ts=0
	for f in "$(git -C "$wt" rev-parse --git-path index 2>/dev/null)" "$(git -C "$wt" rev-parse --git-path HEAD 2>/dev/null)"; do
		case "$f" in /*|?:*) ;; *) f="$wt/$f" ;; esac
		t=$(mtime "$f"); [ "$t" -gt "$last_ts" ] 2>/dev/null && last_ts=$t
	done
	last_days=$([ "$last_ts" -gt 0 ] && echo $(( (now - last_ts) / 86400 )) || echo 9999)
	last=$([ "$last_ts" -gt 0 ] && echo "${last_days}d" || echo "?")

	case "$dirty" in wip:*) bucket=hold-wip ;; *)
		case "$pr" in */open|*/draft) bucket=hold-open-pr ;; *)
			if [ "$last_days" -le "$recent_days" ]; then bucket=check-in-use
			elif [ "$merged" = YES ] || [ "$pr" != "-" ]; then bucket=safe
			else bucket=review; fi ;;
		esac ;;
	esac

	printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" \
		"$size" "$age" "$merged" "$dirty" "$remote" "$pr" "$last" "$bucket" "$wt"
done | sort -t"$(printf '\t')" -k1,1 -rh

rm -f "$prs"
