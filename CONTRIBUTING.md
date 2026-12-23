# Contributing to CasterV2

Thanks for wanting to help improve CasterV2! Here's how the repo is organized and how to submit changes smoothly.

## Branching Workflow

CasterV2 uses a three-branch flow:

- **`dev`** — active development; open feature and fix pull requests against this branch.
- **`beta`** — staging/pre-release testing; changes are merged from `dev` to `beta` for review before release.
- **`stable`** — release-ready code; only promoted from `beta`.

For most contributions, branch off `dev`:

```bash
git checkout dev
git pull origin dev
git checkout -b fix/short-description
```

## Local Setup

1. **Fork and clone** the repository, then move into the project folder.
2. **Create a virtual environment and install dependencies:**
   ```bash
   python -m venv .venv
   source .venv/bin/activate   # Windows: .venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. **Configure your environment:**
   ```bash
   cp .env.example .env        # Windows PowerShell: Copy-Item .env.example .env
   ```
   By default, `DB_MODE=sqlite` uses a local database (`instance/caster.db`), so you don't need PostgreSQL running to develop or test. Never commit your `.env` file or real credentials.
4. **Optional demo data:** open `/deploy` and use **Seed Demo Users & Posts** to load sample accounts and posts for local testing.

## Checks Before Opening a Pull Request

Run linting and tests locally if you have dev tools installed:

```bash
ruff check .
pytest
```

## Pull Request Guidelines

- Target the **`dev`** branch unless fixing an urgent issue on `beta` or `stable`.
- Keep PRs focused—one bug fix or feature per PR makes review much easier.
- Write a clear title and short description explaining **what** changed and **why**.
- Include screenshots or a brief note if you changed HTML templates, CSS, or JavaScript.
- Make sure no `.env` files, local `.db` files, or debug print statements are included in the diff.

## Reporting Bugs & Suggesting Features

Open a GitHub Issue with:

- **Bugs:** steps to reproduce, expected vs. actual behavior, and any relevant error output or browser/Python version.
- **Features:** the problem you're trying to solve and a brief outline of the proposed behavior.
