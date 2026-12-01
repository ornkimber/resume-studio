# Resume Studio

This repository contains two independently runnable applications:

- [Tauri app](tauri/README.md): Resume Studio, the React/TypeScript desktop editor
  with its own Python document engine, fixtures, tests, and packaging.
- [Legacy Python app](legacy-python/README.md): the original YAML-to-DOCX CLI
  and Tkinter interface, with its own samples, dependencies, and build script.

Both projects share this Git repository. The Tauri app does not import files
from the legacy project. Export generated DOCX files to PDF in Word when ready.

All included resume data is fictional. The English sample uses **John Doe** and
the Chinese sample uses **陈大文**. Employers, schools, achievements, and locations
are invented, and contact links use `example.com`.

## Tauri app features

- YAML and TOML editing for resume content and styles, with explicit conversion.
- Live document preview and actionable generation errors.
- Saved versions, source comparisons, document comparisons, and restore.
- English and Chinese typography using the reference Python renderer.
- Local draft storage, source import/export, workspace backups, and DOCX export.

The preview is approximate; review final pagination in Word. PDF export is a
separate step, and the app does not upload resumes to a server.

## Start the desktop app

Windows development requires Python 3.11+, Node.js 24 LTS, npm, Rust with the MSVC
toolchain, Microsoft C++ Build Tools, and WebView2. The pinned Rust toolchain is
selected by `tauri/rust-toolchain.toml`.

```powershell
cd tauri
python -m pip install -r python/requirements.txt
npm ci
npm run desktop
```

For browser development, run `npm run dev` instead and open
`http://127.0.0.1:1420`. The development server starts the same Python engine.
See [the application README](tauri/README.md) for storage, recovery,
architecture, and detailed build instructions.

## Build a Windows installer

From `tauri/`:

```powershell
python -m pip install -r python/requirements-build.txt
npm ci
npm run desktop:build
```

The installer is created in `src-tauri/target/release/bundle/nsis/`. It includes
Python and the document libraries. The installer is currently unsigned.

## Repository layout

- `tauri/`: desktop application, document engine, fixtures, tests, and build tooling.
- `legacy-python/`: original Python CLI, Tkinter UI, samples, styles, and build tooling.
- `scripts/`: shared public-sample checks and Tauri release-version validation.
- `.github/`: CI, draft release automation, and dependency update configuration.

Each application has its own README and dependency files. Run its commands from
that application's folder.

## Legacy Python app

From the repository root:

```powershell
cd legacy-python
python -m pip install -r requirements.txt
python resume_builder_ui.py
```

For command-line generation, run these commands from `legacy-python/`:

```powershell
python generate_resume.py --input resume_en.yaml --config style_config.yaml --lang en --output resume_en.docx
python generate_resume.py --input resume_zh.yaml --config style_config.yaml --lang zh --output resume_zh.docx
.\export_pdf_word.ps1 -Both
```

The legacy CLI accepts YAML. The Tauri app and `tauri/python/engine.py` accept
both YAML and TOML. Both support `summary`, `skills`, `experience`, `education`,
and `bullets` sections. See the [legacy project README](legacy-python/README.md)
for its standalone executable build.

## CI and releases

[GitHub Actions](.github/workflows/ci.yml) runs on pushes, pull requests, and manual
dispatch. It checks fictional fixtures and tracked files, runs TypeScript, Python,
browser, and Rust tests, checks both legacy CLI languages, builds the Windows
installer, and exercises the packaged
Python engine in both languages. Successful runs expose a Windows installer and
SHA-256 checksums as an artifact. Actions are pinned to commit hashes; Dependabot
proposes action and dependency updates.

To prepare a release, update the version in `tauri/package.json`,
`tauri/src-tauri/Cargo.toml`, and `tauri/src-tauri/tauri.conf.json`,
then refresh the npm and Cargo lockfiles. Commit the version change and push a
matching tag such as `v0.1.0`. After all checks pass, the workflow creates a
**draft GitHub release** containing the installer and checksums. Review it in
GitHub and publish when ready. Reruns can update draft assets but cannot overwrite
an already published release.

The workflow uses the repository's built-in `GITHUB_TOKEN`; no personal token or
signing secret is required. GitHub Actions must be enabled on the destination
repository. Hosted CI and release jobs run only after the repository is pushed.
The action setup follows the official [checkout](https://github.com/actions/checkout),
[Node.js](https://github.com/actions/setup-node), and
[Python](https://github.com/actions/setup-python) action documentation.

## Keep personal data local

Keep real resume sources and exports outside this repository or in the ignored
`private/` or `workspace/` directories. Resume revision folders named `resume_history/`
and exported `resume-studio-backup*.json` files are also ignored. Do not replace the
committed fictional fixtures with a real resume. Workspaces, backup files, generated
documents, binaries, dependency folders, and build/test caches are ignored. App data
is stored outside the checkout; browser development data lives in the ignored
`tauri/.test-data/` directory.

Before committing, run `python scripts/check_public_tree.py` and review
`git diff --cached`. The checker catches known artifact paths and changes to the
fictional sample identities; it is not a general detector for personal information
or credentials. Git retains committed content even after a file is deleted, so
review staged content before the first public push.
