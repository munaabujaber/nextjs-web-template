# Vercel setup

## Deploy from main

1. Open [New Project](https://vercel.com/new) in Vercel and connect GitHub.
2. Under **Import Git Repository**, click **Import** next to `munaabujaber/catintheloop-web`.
3. Set **Application Preset** to **Next.js** and **Root Directory** to `./`.
4. Keep the default install command, build command (`npm run build`), and output directory.
5. Click **Deploy** to create the first production deployment from `main`.

## Project settings

In the project, open **Settings** and save the following values.

| Section                   | Setting               | Value                            |
| ------------------------- | --------------------- | -------------------------------- |
| Environments → Production | Branch Tracking       | `main`                           |
| Build and Deployment      | Node.js Version       | `26.x`                           |
| Deployment Protection     | Vercel Authentication | Enabled with Standard Protection |

The app needs no custom **Environment Variables** for **Preview** or **Production**.

## Automatic deployments

Keep the GitHub repository connected to Vercel.

[vercel.json](../vercel.json) sets `git.deploymentEnabled` to `false` to prevent duplicate deployments.

GitHub Actions handles [preview and production deployments](../README.md#deployments).

## GitHub credentials

From the repository root, sign in and link the existing Vercel project.

```bash
npx vercel login
npx vercel link
```

In `.vercel/repo.json`, find `catintheloop-web` under `projects`. Copy its `orgId` and `id` into both
[GitHub environments](github-repo-setup.md#deployment-environments).

1. In your personal Vercel account, open [Settings → Tokens](https://vercel.com/account/tokens).
2. Name the token `catintheloop-web-preview`. Under **Scope**, select your team, then this project.
3. Choose an expiration and click **Create**. Copy the token while it is visible.
4. Save it as `VERCEL_TOKEN` in GitHub’s `preview` environment.
5. Repeat with a separate `catintheloop-web-production` token for `production`.
