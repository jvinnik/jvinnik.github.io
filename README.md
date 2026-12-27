# JoJo Cloud Security — V1

MkDocs starter project for the GitHub user site at **https://jvinnik.github.io/**.

## Scope

| Version | Resources and functionality |
| --- | --- |
| V1 | MkDocs, Material theme, public GitHub Pages site, automatic deployment, strict build validation, search, light/dark themes, initial navigation, lab catalog and documentation template |

The site starter contains no AWS credentials, live infrastructure, Terraform state or full lab deployment bundles.

## 1. Create an empty GitHub repository

Open https://github.com/new and create a **public** repository named exactly `jvinnik.github.io` under the `jvinnik` account.

Choose an empty repository: do not add a README, license or gitignore during creation. If that repository already exists and contains files, do not initialize or force-push over it; clone it first and review/merge the starter files.

In the repository, go to **Settings → Pages → Build and deployment → Source → GitHub Actions**. If the setting is unavailable until the first push, configure it after pushing and rerun the workflow.

## 2. Set up the local site

Extract the archive and open the extracted folder in macOS Terminal.

```bash
cd jojo-mkdocs-v1
bash scripts/setup.sh
source .venv/bin/activate
mkdocs serve
```

Open http://127.0.0.1:8000/ to view the site. Press Ctrl+C to stop the preview. To validate at any time, run `mkdocs build --strict`.

Python 3.11+ is required (Python 3.12 is used in GitHub Actions). Install it from python.org if needed. No Homebrew, Node.js, AWS account or Terraform installation is needed for the site.

## 3. Publish the source

Only run the following for a new, empty repository. Review the files and the staged changes before committing.

```bash
git init -b main
git remote add origin https://github.com/jvinnik/jvinnik.github.io.git
git add .
git diff --cached --stat
git commit -m "V1: initialize cloud security documentation"
git push -u origin main
```

Authenticate with your normal GitHub credentials when prompted (for HTTPS, GitHub supports tokens or credential helpers rather than account passwords). Do not save credentials in the repository.

## 4. Verify deployment

1. Open https://github.com/jvinnik/jvinnik.github.io/actions.
2. Select the **Validate and deploy documentation** workflow.
3. Confirm both build and deploy succeeded.
4. Visit https://jvinnik.github.io/ and check navigation, search, and code formatting.

If needed, enable the Pages source as described above, then use the Actions tab to manually run the workflow on `main`.

Pull requests run a strict build only. Updates on `main` build and deploy automatically. The deployment job alone has permission to publish Pages.

## 5. Add a lab

Create a Markdown file under `docs/aws-labs/`, add its entry under `nav` in `mkdocs.yml`, and link it from the lab catalog. For example:

```yaml
  - AWS Security Labs:
      - Lab catalog: aws-labs/index.md
      - CloudTrail: aws-labs/cloudtrail.md
```

Validate locally, commit, and push. Only publish sanitized evidence and reusable source code.

## 6. Maintenance

MkDocs 1.6.1 and Material for MkDocs 9.8.3 are pinned for this starter; the Python dependency tree is not fully locked. Once the first build succeeds, use `python -m pip freeze > requirements.txt` within a fresh project virtualenv if you want to capture the full tested dependency set. Review and update dependencies regularly.

The upstream Material project is scheduled to reach end of life on May 5, 2027. Plan a migration to its maintained successor, Zensical, before that date. See https://squidfunk.github.io/mkdocs-material/getting-started/.

The workflow uses official GitHub Actions major-version tags for readability; consider pinning reviewed commit SHAs and enabling automated dependency updates in a future version. GitHub Pages is public: never commit confidential configuration, credentials, private keys, or unsanitized log evidence. Restrict the github-pages deployment environment to main where your GitHub settings permit it.

## References

- https://www.mkdocs.org/
- https://squidfunk.github.io/mkdocs-material/
- https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages
