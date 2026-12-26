# GitHub repository setup

## Pull requests

### Automatic branch deletion

In **Settings → General → Pull Requests**, enable **Automatically delete head branches**.

GitHub automatically deletes development branches after their pull requests are merged.

## Rulesets

### Protect main

The [ruleset](../.github/rulesets/main.json) blocks direct pushes, force pushes, and deletion of `main`.
It requires a pull request but allows merging without reviewer approval.

Before merging, the branch must be up to date with `main` and pass both checks in the [PR checks workflow](../.github/workflows/pr-checks.yml).

- `Lint` runs `npm run lint`.
- `Format` runs `npm run format:check`.

#### Import

1. Wait for both checks to pass on a PR targeting `main`.
2. In GitHub, open **Settings → Rules → Rulesets**.
3. Select **New ruleset → Import a ruleset** and upload `.github/rulesets/main.json`.
4. Confirm that the ruleset is **Active**, targets `main`, and requires `Lint` and `Format` from GitHub Actions.
5. Click **Create** and verify that both checks appear as required on the PR.

#### Update

After making changes to `.github/rulesets/main.json` and merging it to `main`, switch to `main` and pull the latest changes.
You must run the commands below for GitHub to enforce the updated rules.

```bash
ruleset_id=$(gh api 'repos/{owner}/{repo}/rulesets?includes_parents=false' \
  --jq '.[] | select(.name == "Protect main") | .id')

gh api --method PUT "repos/{owner}/{repo}/rulesets/${ruleset_id:?Protect main not found}" \
  --input .github/rulesets/main.json --jq '{name, enforcement}'
```
