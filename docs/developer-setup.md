# Developer setup

## Git automation

Install [GitHub CLI](https://cli.github.com/). Run these commands in Bash from the project root.

### First-time setup

```bash
# Once per machine
gh auth login
cp .github/scripts/git.sh ~/.git-wrapper.sh
echo 'source ~/.git-wrapper.sh' >> ~/.bashrc
source ~/.git-wrapper.sh

# Once per clone
git config --local push.autoSetupRemote true
git config --local fetch.prune true
git config --local repo.autoPR true
git config --local repo.autoCleanup true
```

### Update the script

After changes to the Git wrapper, run:

```bash
cp .github/scripts/git.sh ~/.git-wrapper.sh
source ~/.git-wrapper.sh
```

### For each issue

1. On the GitHub issue page, click **Create a branch** under **Development**.
2. Keep the default `<issue-number>-<issue-title>` format.
3. Check out the branch locally, commit your changes, and run `git push` in Bash.

The first push opens a draft PR with the issue title and assigns it to you.

### After merging a pull request

```bash
git switch main
git pull
```

Git automatically prunes stale remote-tracking references.

The wrapper deletes local branches whose PRs were merged into `main` and whose remote branches were deleted.

Branches with unpushed commits or active worktrees are preserved.

## Agent skills

Agent skills are optional and provide additional guidance to coding agents.

See [skills-lock.json](../skills-lock.json) for the project's configured skills and [AGENTS.md](../AGENTS.md#agent-skills) for when each one is used by a coding agent.

### First-time setup

Run once from the project root to install the skills defined in `skills-lock.json`.

```bash
npx skills install
```

Start a new coding agent session to discover the installed skills.

### Skill management

| Task                        | Command                         |
| --------------------------- | ------------------------------- |
| List installed Codex skills | `npx skills list --agent codex` |
| Check for updates           | `npx skills check --project`    |
| Update project skills       | `npx skills update --project`   |

After updating skills, review and commit `skills-lock.json`.
