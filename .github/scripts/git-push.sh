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

git() {
  command git "$@" || return
  [[ $1 == push && $(command git config --local repo.autoPR) == true ]] || return 0
  create_draft_pr || echo "Warning: Push succeeded, but draft PR creation failed. See the error above." >&2
}
