set -euo pipefail

project=$(cd "$1" && pwd -P)
branch=$2
base=$3
worktree="$project/.gotham/worktrees/$branch"

git -C "$project" check-ref-format "refs/heads/$branch"
if [[ "$branch" == main ]]; then
    echo 'main is not a task branch.' >&2
    exit 1
fi

remote_ref="refs/heads/$branch"
tracking_ref="refs/remotes/origin/$branch"
if git -C "$project" ls-remote --exit-code origin "$remote_ref" >/dev/null; then
    git -C "$project" fetch --no-tags --no-write-fetch-head origin "+$remote_ref:$tracking_ref" >&2
else
    status=$?
    [[ $status == 2 && -n "$base" ]] || exit "$status"
    if ! git -C "$project" show-ref --verify --quiet "$remote_ref"; then
        git -C "$project" check-ref-format "refs/heads/$base"
        git -C "$project" fetch --no-tags --no-write-fetch-head origin \
            "+refs/heads/$base:refs/remotes/origin/$base" >&2
        git -C "$project" branch --no-track -- "$branch" "refs/remotes/origin/$base" >&2
    fi
    git -C "$project" push origin "$remote_ref:$remote_ref" >&2
    git -C "$project" fetch --no-tags --no-write-fetch-head origin "+$remote_ref:$tracking_ref" >&2
fi

if ! git -C "$project" show-ref --verify --quiet "$remote_ref"; then
    git -C "$project" branch --no-track -- "$branch" "$tracking_ref" >&2
fi

exclude=$(git -C "$project" rev-parse --path-format=absolute --git-path info/exclude)
if ! git -C "$project" check-ignore -q -- .gotham/worktrees/; then
    printf '\n/.gotham/worktrees/\n' >> "$exclude"
    git -C "$project" check-ignore -q -- .gotham/worktrees/
fi

if [[ -e "$worktree" || -L "$worktree" ]]; then
    [[ ! -L "$worktree" ]]
    [[ "$(git -C "$worktree" rev-parse --show-prefix)" == '' ]]
    [[ "$(git -C "$worktree" symbolic-ref --short HEAD)" == "$branch" ]]
    [[ "$(git -C "$worktree" rev-parse --path-format=absolute --git-common-dir)" == \
       "$(git -C "$project" rev-parse --path-format=absolute --git-common-dir)" ]]
else
    mkdir -p "$(dirname "$worktree")"
    git -C "$project" worktree add -- "$worktree" "$branch" >&2
fi

git -C "$worktree" rev-parse --show-toplevel
