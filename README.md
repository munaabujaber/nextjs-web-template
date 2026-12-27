# Next.js Web Template

A Next.js starter with TypeScript and Tailwind CSS.
Check out the [Live demo](https://nextjs-web-template.vercel.app/).

## Features

- App Router and a responsive homepage
- ESLint and Oxfmt
- GitHub Actions for lint, format and build checks
- Optional Git automation and Vercel deployments

## Quick start

Use Node.js 26.x and npm. Local development requires no credentials or external services.

1. Select **Use this template → Create a new repository** on GitHub.
2. Clone your new repository and open its directory.
3. Run the following commands.

```bash
npm ci
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

## Customize

Replace `my-app` with your package name.

```bash
npm pkg set name=my-app
npm install --package-lock-only
```

Edit the title and description in `app/layout.tsx` and the homepage in `app/page.tsx`.

## Project structure

- `app/` contains pages, layouts and global styles.
- `.github/` contains workflows, scripts, rulesets and issue templates.
- `docs/` contains setup guides.

## Development setup

If you use VS Code, install the recommended extensions.

- [ESLint](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint) reports linting issues as you type.
- [Oxc](https://marketplace.visualstudio.com/items?itemName=oxc.oxc-vscode) formats files with Oxfmt on save.
- [GitHub Actions](https://marketplace.visualstudio.com/items?itemName=github.vscode-github-actions) provides workflow editing support.

If formatting on save doesn't work after installing dependencies, open the Command Palette and run `Oxc: Restart oxfmt Server`.

The workspace uses two-space indentation, inserts spaces instead of tabs, and displays a vertical ruler at 100 characters.

- [Developer setup](docs/developer-setup.md) covers Git automation and agent skills.
- [Vercel setup](docs/vercel-setup.md) covers the first deployment and access tokens.
- [GitHub setup](docs/github-repo-setup.md) covers branch rules, PR checks, and environments.

## Development commands

| Task                                       | Command                                |
| ------------------------------------------ | -------------------------------------- |
| Start the development server               | `npm run dev`                          |
| Run ESLint                                 | `npm run lint`                         |
| Format files with Oxfmt                    | `npm run format`                       |
| Check formatting with Oxfmt                | `npm run format:check`                 |
| Generate route types and check TypeScript  | `npx next typegen && npx tsc --noEmit` |
| Create a production build                  | `npm run build`                        |
| Start the production server after building | `npm start`                            |

## Deployments

Vercel deployments are optional and disabled by default.

See [GitHub setup](docs/github-repo-setup.md#deployment-environments) to enable deployments.

### Preview

Opening, reopening, or updating a PR targeting `main` triggers the PR checks, including for draft PRs.

When deployments are enabled, PRs from the same repository receive a preview after `Lint`, `Format`, and `Build` pass.
Fork and Dependabot PRs do not receive previews.
Open **View deployment** on the PR to access it.

New commits cancel outdated workflow runs.

#### Preview cleanup

Each development branch keeps one preview deployment.

- A successful deployment removes previous previews for the same branch.
- Closing or merging a PR removes its previews.
- Deleting a development branch removes its previews.

Preview cleanup does not affect production deployments.

### Production

When deployments are enabled, merging a PR into `main` triggers a production deployment.
Only one production deployment runs at a time.

## License

[MIT](LICENSE)
