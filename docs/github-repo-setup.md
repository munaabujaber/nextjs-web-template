# GitHub repository setup

## Pull requests

### Automatic branch deletion

In **Settings → General → Pull Requests**, enable **Automatically delete head branches**.

GitHub automatically deletes development branches after their pull requests are merged.

## Rulesets

### Protect main

The [ruleset](../.github/rulesets/main.json) blocks direct pushes, force pushes, and deletion of `main`.
It requires a pull request but allows merging without reviewer approval.

Before merging, the branch must be up to date with `main` and satisfy all required checks in the [PR checks workflow](../.github/workflows/pr-checks.yml).

- `Lint` runs `npm run lint`.
- `Format` runs `npm run format:check`.
- `Build` runs `npm run build`.
- `Preview Vercel deployment` deploys the preview after all other checks pass.

The preview check is skipped when deployments are disabled or the PR comes from a fork or Dependabot. Skipped checks do not block merging.

#### Import

1. Wait for all four checks to complete on a PR targeting `main`.
2. In GitHub, open **Settings → Rules → Rulesets**.
3. Select **New ruleset → Import a ruleset** and upload `.github/rulesets/main.json`.
4. Confirm that the ruleset is **Active**, targets `main`, and requires all four checks from GitHub Actions.
5. Click **Create** and verify that all four checks appear as required on the PR.

#### Update

After making changes to `.github/rulesets/main.json` and merging it to `main`, switch to `main` and pull the latest changes.
You must run the commands below for GitHub to enforce the updated rules.

```bash
ruleset_id=$(gh api 'repos/{owner}/{repo}/rulesets?includes_parents=false' \
  --jq '.[] | select(.name == "Protect main") | .id')

gh api --method PUT "repos/{owner}/{repo}/rulesets/${ruleset_id:?Protect main not found}" \
  --input .github/rulesets/main.json --jq '{name, enforcement}'
```

## Deployment environments

Vercel deployments are optional and disabled by default. Skip this section if you do not use Vercel.

For each environment below, open **Settings → Environments → New environment** in the repository.

1. Enter the environment name and click **Configure environment**.
2. Under **Deployment branches and tags**, choose **Selected branches and tags**.
3. Click **Add deployment branch or tag rule** and select **Branch**.
4. Enter the pattern below and click **Add rule**.

| Environment  | Branch pattern      | Workflow event                 |
| ------------ | ------------------- | ------------------------------ |
| `preview`    | `refs/pull/*/merge` | Pull requests                  |
| `preview`    | `main`              | Merged PRs and branch deletion |
| `production` | `main`              | Pushes to `main`               |

Use **Add environment secret** and **Add environment variable** in each environment.
Get the values from the [Vercel setup guide](vercel-setup.md#github-credentials).

| Name                | Type     | Value                                         |
| ------------------- | -------- | --------------------------------------------- |
| `VERCEL_TOKEN`      | Secret   | The project-scoped token for this environment |
| `VERCEL_ORG_ID`     | Variable | `orgId` from `.vercel/repo.json`              |
| `VERCEL_PROJECT_ID` | Variable | `id` from `.vercel/repo.json`                 |

### Enable Vercel deployments

After configuring both environments, open **Settings → Secrets and variables → Actions → Variables**.

1. Click **New repository variable**.
2. Set **Name** to `VERCEL_ENABLED`.
3. Set **Value** to `true`.
4. Click **Add variable**.

To disable deployments, delete the variable or set it to `false`.
