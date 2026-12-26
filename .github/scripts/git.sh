create_draft_pr() {
  local branch issue open_prs title
  branch=$(command git branch --show-current)
  [[ $branch =~ ^[0-9]+- ]] || return 0

  open_prs=$(gh pr list --head "$branch" --state open --json number --jq length) || return
  [[ $open_prs == 0 ]] || return 0

  issue=${branch%%-*}
  title=$(gh issue view "$issue" --json title --jq .title) || return
  gh pr create --draft --head "$branch" --title "$title" --body "Closes #$issue" --assignee @me
}

cleanup_merged_branches() {
  local branch upstream worktree remote merged tip
  local format='%(refname:lstrip=2) %(upstream) %(worktreepath)'

  while read -r branch upstream worktree; do
    [[ $branch != main && -z $worktree ]] || continue
    [[ $upstream == "refs/remotes/origin/$branch" ]] || continue
    command git show-ref --verify --quiet "$upstream" && continue

    remote=$(command git ls-remote --heads origin "refs/heads/$branch") || continue
    [[ -z $remote ]] || continue

    merged=$(gh pr list --head "$branch" --base main --state merged --limit 1 \
      --json headRefOid,isCrossRepository \
      --jq '.[0] | select(.isCrossRepository == false) | .headRefOid') || continue

    tip=$(command git rev-parse --verify "refs/heads/$branch") || continue
    [[ $tip == "$merged" ]] || continue

    if [[ ${1:-} == --delete ]]; then
      command git branch -D -- "$branch"
    else
      echo "Would delete $branch"
    fi
  done < <(command git for-each-ref --format="$format" refs/heads)
}

git() {
  command git "$@" || return

  if [[ $1 == push && $(command git config --local repo.autoPR) == true ]]; then
    create_draft_pr || echo "Warning: Push succeeded, but draft PR creation failed. See the error above." >&2
  elif [[ $1 == pull && " $* " != *" --dry-run "* &&
          $(command git config --local repo.autoCleanup) == true &&
          $(command git branch --show-current) == main ]]; then
    cleanup_merged_branches --delete
  fi
}
