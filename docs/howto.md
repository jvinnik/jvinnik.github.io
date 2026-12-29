# HowTo — update the documentation site

Use this guide to maintain JoJo Cloud Security, add new AWS security lab pages, preview changes locally, and publish them to GitHub Pages.

Each command or configuration example below has a copy-to-clipboard button in the website. Run the commands from the root of your local documentation repository unless a step says otherwise.

!!! note "Publishing model"
    The `main` branch is the source of truth. GitHub Actions builds the Markdown documentation and deploys the generated website; do not edit or manually upload the generated `site/` directory.

## 1. Set up the local environment (one time)

If you already have a working local copy of this repository and its Python virtual environment, skip to Step 2. On a new computer, clone the existing repository instead of running `git init` again.

```bash
git clone https://github.com/jvinnik/jvinnik.github.io.git
cd jvinnik.github.io
```

Verify Git and Python. This GitHub repository uses SHA-256; use Git 2.41 or newer and Python 3.11 or newer (GitHub Actions uses Python 3.12).

```bash
git --version
git rev-parse --show-object-format
python3 --version
```

The object format should be `sha256`. Install the pinned MkDocs dependencies in the local virtual environment with the existing setup script.

```bash
bash scripts/setup.sh
```

If HTTPS authentication is requested when pushing, enter your GitHub username and a repository-scoped personal access token as the password. The token needs **Contents: read and write**; if updating workflow files it also needs **Workflows: read and write**. Store credentials securely (for example, in macOS Keychain), not in commands or documentation.

## 2. Synchronize with GitHub

Open Terminal in your existing project directory. Check the working tree before pulling. If you have unfinished changes, commit or otherwise preserve them first.

```bash
git status --short
git switch main
git pull --ff-only origin main
```

If the pull cannot fast-forward, stop and review the branch history before proceeding. Do not force-push or discard local edits.

## 3. Choose what to update

| File or directory | Purpose |
| --- | --- |
| `docs/index.md` | Homepage content |
| `docs/howto.md` | This maintenance guide |
| `docs/aws-labs/index.md` | AWS security lab catalog |
| `docs/aws-labs/*.md` | Individual AWS lab pages |
| `docs/terraform/` | Terraform documentation |
| `docs/guides/lab-template.md` | Reusable lab documentation template |
| `mkdocs.yml` | Navigation, theme and site configuration |
| `requirements.txt` | MkDocs and Python dependencies |
| `.github/workflows/deploy.yml` | GitHub Actions build and deployment |

To modify existing content, edit the appropriate Markdown file. For example:

```bash
nano docs/index.md
```

In Nano, press Ctrl+O and Enter to save, then Ctrl+X to exit. You can also use your preferred editor.

For existing pages, there is normally no need to modify `mkdocs.yml`. For a new page, follow Step 4.

## 4. Add a new documentation page

### 4.1 Create the Markdown file

For example, create an AWS CloudTrail lab page if it does not exist. If it already exists, simply edit it.

```bash
touch docs/aws-labs/cloudtrail.md
nano docs/aws-labs/cloudtrail.md
```

Copy this Markdown outline into the new file and replace the placeholders with validated lab details. Do not overwrite an existing lab.

```markdown
# AWS CloudTrail Lab

## Overview

Describe the lab's objective and prerequisites.

## Objectives

- Configure a CloudTrail trail.
- Enable management event logging.
- Deliver logs to Amazon S3.
- Validate security controls.

## Version history

| Version | Resources and functionality | Validation status |
| --- | --- | --- |
| V1 | Initial CloudTrail lab | Not yet tested |

## Architecture

## Terraform deployment

## Validation

## Troubleshooting

## Cleanup

## Exam takeaways
```

For additional guidance, use the [Lab documentation template](guides/lab-template.md).

### 4.2 Add it to the navigation

Open the MkDocs configuration:

```bash
nano mkdocs.yml
```

Under the existing `AWS Security Labs` section, add the CloudTrail entry. Keep the existing entries and indentation. The following example shows the complete V1.1 navigation with the new CloudTrail page added; merge only the necessary line if your navigation has other entries.

```yaml
nav:
  - Home:
      - Overview: index.md
      - HowTo: howto.md
  - AWS Security Labs:
      - Lab catalog: aws-labs/index.md
      - CloudTrail: aws-labs/cloudtrail.md
  - Terraform: terraform/index.md
  - Templates:
      - Lab documentation: guides/lab-template.md
```

### 4.3 Update the lab catalog

Open the catalog and link the new page from the corresponding lab row.

```bash
nano docs/aws-labs/index.md
```

For example, replace the existing CloudTrail row with the following Markdown table row:

```markdown
| [CloudTrail](cloudtrail.md) | Audit trails, event logging, log protection |
```

Use relative Markdown links to other documentation pages.

### 4.4 Add images (optional)

Create an image directory if needed and copy sanitized screenshots or diagrams into it. For example, name the diagram `cloudtrail-architecture.png`.

```bash
mkdir -p docs/assets/images
```

After adding the actual image file, reference it from the lab page in `docs/aws-labs/`:

```markdown
![CloudTrail architecture](../assets/images/cloudtrail-architecture.png)
```

Never publish screenshots containing AWS credentials, unredacted tokens, or other sensitive information.

## 5. Preview locally

Activate the Python virtual environment.

```bash
source .venv/bin/activate
```

Start the local development server.

```bash
mkdocs serve
```

Open [http://127.0.0.1:8000/](http://127.0.0.1:8000/) in your browser. Check the homepage, navigation, new page, links, diagrams, search and copy buttons. MkDocs automatically reloads when documentation changes.

Press Ctrl+C in the Terminal to stop the local development server when finished.

## 6. Validate the build

```bash
mkdocs build --strict
```

Resolve warnings and errors before continuing. The generated website is written to `site/`; it is ignored by Git and should not be committed.

## 7. Review and commit

Review the files before staging.

```bash
git status
git diff
```

Stage only the documentation and navigation changes you intend to publish. The example below assumes the CloudTrail page and catalog were added or updated in Step 4.

```bash
git add docs/aws-labs/cloudtrail.md docs/aws-labs/index.md mkdocs.yml
```

For a routine edit, substitute your actual changed files. Review the staged content, including new files that do not appear in an unstaged diff.

```bash
git diff --cached --stat
git diff --cached
```

!!! warning "Public repository"
    Do not commit AWS credentials, GitHub tokens, SSH private keys, Terraform state, sensitive variable files, or unsanitized security evidence. Review the staged diff before every push.

Create a commit.

```bash
git commit -m "Add AWS CloudTrail lab documentation"
```

Use a descriptive message that matches the actual change.

## 8. Push and publish

```bash
git push origin main
```

A push to `main` triggers the custom GitHub Actions workflow automatically. There is no need to run `mkdocs gh-deploy` or commit generated HTML.

```mermaid
flowchart TD
    A[Edit Markdown and navigation] --> B[Preview locally]
    B --> C[Validate strict build]
    C --> D[Review and commit]
    D --> E[Push to main]
    E --> F[GitHub Actions build]
    F --> G[GitHub Pages deploy]
    G --> H[Verify live website]
```

## 9. Verify the deployment

1. Open [GitHub Actions](https://github.com/jvinnik/jvinnik.github.io/actions).
2. Select **Validate and deploy documentation** for your latest commit.
3. Confirm that the **build** and **deploy** jobs both succeed.
4. Visit [JoJo Cloud Security](https://jvinnik.github.io/) and verify that the changed page, links, navigation, search and command copy buttons work.

| Resource | Location |
| --- | --- |
| Source repository | [GitHub repository](https://github.com/jvinnik/jvinnik.github.io) |
| CI/CD workflow | [GitHub Actions](https://github.com/jvinnik/jvinnik.github.io/actions/workflows/deploy.yml) |
| Hosting configuration | [GitHub Pages settings](https://github.com/jvinnik/jvinnik.github.io/settings/pages) |
| Production site | [jvinnik.github.io](https://jvinnik.github.io/) |
| Local preview | [localhost:8000](http://127.0.0.1:8000/) |

## 10. Troubleshooting

### The website shows the README instead of MkDocs

In [GitHub Pages settings](https://github.com/jvinnik/jvinnik.github.io/settings/pages), select **GitHub Actions** under **Build and deployment → Source**. Do not configure a second workflow.

Then open [Validate and deploy documentation](https://github.com/jvinnik/jvinnik.github.io/actions/workflows/deploy.yml), choose **Run workflow**, select `main`, and run the custom workflow again. After both jobs succeed, refresh the website.

### Git hash algorithm mismatch

Check the local Git repository's object format and the remote URL.

```bash
git rev-parse --show-object-format
git remote -v
```

The remote repository uses SHA-256. If your local repository is SHA-1, preserve any existing commits and changes and clone the remote again into a separate directory with a compatible Git version. Do not delete your Git history or change the existing repository's object format in place.

### MkDocs command not available

Activate the virtual environment. If dependencies are missing, run the existing setup script first.

```bash
bash scripts/setup.sh
source .venv/bin/activate
mkdocs --version
```

### Build fails

Run the same strict validation used by CI, inspect the first error, and correct any missing navigation files, broken links, or YAML indentation problems.

```bash
mkdocs build --strict
```

### Code blocks have no copy button

The Material theme enables copy buttons through the existing feature setting. Ensure these entries remain in the configuration; do not replace the rest of the theme settings.

```yaml
theme:
  features:
    - content.code.copy
```

Use fenced code blocks with a language identifier such as `bash`, `yaml`, or `markdown` for commands and configuration examples.

## 11. Daily update checklist

Use this quick reference after the initial environment setup. Stop if synchronization or validation fails. Review the staged changes before continuing.

**Synchronize**

```bash
git status --short
git pull --ff-only origin main
```

**Edit, activate and validate**

Edit the applicable Markdown files and update navigation when necessary.

```bash
source .venv/bin/activate
mkdocs build --strict
```

**Review and stage**

```bash
git status
git diff
git add docs/ mkdocs.yml
git diff --cached
```

**Commit and publish**

```bash
git commit -m "Update documentation"
git push origin main
```

Finally, verify [GitHub Actions](https://github.com/jvinnik/jvinnik.github.io/actions) and the [live site](https://jvinnik.github.io/).

## References

- [MkDocs user guide](https://www.mkdocs.org/user-guide/)
- [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/)
- [GitHub Pages custom workflow documentation](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages)
