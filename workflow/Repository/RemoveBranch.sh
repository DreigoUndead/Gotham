set -euo pipefail

project=$(cd "$1" && pwd -P)
branch=$2
worktree="$project/.gotham/worktrees/$branch"
ref="refs/heads/$branch"
tracking_ref="refs/remotes/origin/$branch"

git -C "$project" check-ref-format "$ref"
[[ "$branch" != main ]]

remote=$(git -C "$project" ls-remote --heads origin "$ref")
if [[ -n "$remote" ]]; then
    git -C "$project" fetch --no-tags --no-write-fetch-head origin "+$ref:$tracking_ref" >&2
    published=$tracking_ref
else
    git -C "$project" fetch --no-tags --no-write-fetch-head origin "+refs/heads/main:refs/remotes/origin/main" >&2
    published=refs/remotes/origin/main
fi

if git -C "$project" show-ref --verify --quiet "$ref"; then
    git -C "$project" merge-base --is-ancestor "$ref" "$published"
fi

if [[ -e "$worktree" || -L "$worktree" ]]; then
    [[ ! -L "$worktree" ]]
    [[ "$(git -C "$worktree" rev-parse --show-prefix)" == '' ]]
    [[ "$(git -C "$worktree" symbolic-ref --short HEAD)" == "$branch" ]]
    [[ "$(git -C "$worktree" rev-parse --path-format=absolute --git-common-dir)" == \
       "$(git -C "$project" rev-parse --path-format=absolute --git-common-dir)" ]]
    git -C "$project" worktree remove -- "$worktree" >&2
fi

if git -C "$project" show-ref --verify --quiet "$ref"; then
    git -C "$project" branch -D -- "$branch" >&2
fi

if [[ -n "$remote" ]]; then
    revision=${remote%%$'\t'*}
    git -C "$project" push --force-with-lease="$ref:$revision" origin ":$ref" >&2
fi
printf 'Removed branch %s and its worktree.\n' "$branch"
