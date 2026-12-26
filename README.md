# Cat in the Loop

The web app for `catintheloop.com`, built with Next.js, TypeScript, and Tailwind CSS.

## Local development

Use Node.js 26 for local development. From the project root, run `npm ci` to install dependencies.

### Developer setup

If you use VS Code, install the recommended extensions.

- [ESLint](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint) reports linting issues as you type.
- [Oxc](https://marketplace.visualstudio.com/items?itemName=oxc.oxc-vscode) formats files with Oxfmt on save.
- [GitHub Actions](https://marketplace.visualstudio.com/items?itemName=github.vscode-github-actions) provides workflow editing support.

If formatting on save doesn't work after installing dependencies, open the Command Palette and run `Oxc: Restart oxfmt Server`.

The workspace uses two-space indentation, inserts spaces instead of tabs, and displays a vertical ruler at 100 characters.

See the [GitHub repository setup guide](docs/github-repo-setup.md) for branch protection and required PR checks.
See the [developer setup guide](docs/developer-setup.md) to enable automatic draft pull requests and install agent skills.

### Development commands

| Task                                       | Command                                |
| ------------------------------------------ | -------------------------------------- |
| Start the development server               | `npm run dev`                          |
| Run ESLint                                 | `npm run lint`                         |
| Format files with Oxfmt                    | `npm run format`                       |
| Check formatting with Oxfmt                | `npm run format:check`                 |
| Generate route types and check TypeScript  | `npx next typegen && npx tsc --noEmit` |
| Create a production build                  | `npm run build`                        |
| Start the production server after building | `npm start`                            |

Open [http://localhost:3000](http://localhost:3000) after starting either server.
