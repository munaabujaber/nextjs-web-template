# Developer setup

## Automatic draft PRs

Install [GitHub CLI](https://cli.github.com/). Run these commands in Bash from the project root, and follow the prompted instructions.

```bash
# Once per machine
gh auth login
cat .github/scripts/git-push.sh >> ~/.bashrc
source .github/scripts/git-push.sh

# Once per clone
git config --local push.autoSetupRemote true
git config --local repo.autoPR true
```

### For each issue

1. On the GitHub issue page, click **Create a branch** under **Development**.
2. Keep the default `<issue-number>-<issue-title>` format, for example `3-automate-draft-prs`. The script uses the number before the first hyphen to find the issue.
3. Check out the branch locally, commit your changes, and run `git push` in Bash.

The first push opens a draft PR with the issue title and assigns it to you.
