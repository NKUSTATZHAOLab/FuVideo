# Contributing to NKUZhao Lab Projects

> ⚠️ **IMPORTANT: main branch protection is MANUAL**
>
> Due to GitHub Free plan limitations for private repositories, branch protection rules **cannot be enforced by the platform**. All lab members **must** follow the rules below **manually**. Violations will be caught during code review.
>
> - **NEVER push directly to `main`** — all changes MUST go through feature branches and Pull Requests.
> - **All PRs require at least one review** from the PI or a designated senior member before merging.
> - CI checks must pass before merging.

---

## Git Workflow: GitHub Flow

We use **GitHub Flow** — a simple, branch-based workflow:

1. **Create a branch** from `main` for every new feature or fix:
   ```bash
   git checkout main
   git pull origin main
   git checkout -b feature/your-feature-name
   # or: git checkout -b fix/your-bugfix-name
   ```

2. **Make changes** and commit frequently with clear messages.

3. **Push your branch** to GitHub:
   ```bash
   git push origin feature/your-feature-name
   ```

4. **Open a Pull Request** (PR) on GitHub against the `main` branch.

5. **Request a review** from the PI or a designated reviewer.

6. **Address feedback** by pushing additional commits to your branch.

7. **Merge** only after approval and CI checks pass.

### Branch Naming Conventions

- `feature/<short-description>` — New features
- `fix/<short-description>` — Bug fixes
- `docs/<short-description>` — Documentation changes
- `refactor/<short-description>` — Code refactoring
- `exp/<short-description>` — Experimental work

## Commit Message Convention

We follow **Conventional Commits**:

```
<type>(<scope>): <short summary>

[optional body]

[optional footer]
```

### Types

- `feat` — A new feature
- `fix` — A bug fix
- `docs` — Documentation changes
- `style` — Code style changes (formatting, etc.)
- `refactor` — Code changes that neither fix bugs nor add features
- `test` — Adding or updating tests
- `chore` — Maintenance tasks, dependency updates, etc.

### Examples

```
feat(model): add attention mechanism to transformer
fix(data): handle missing values in preprocessing
docs(readme): update installation instructions
test(trainer): add unit tests for training loop
```

## Code Review Process

1. **Author** opens a PR with a clear description, linked issues, and test notes.
2. **Reviewer** checks for:
   - Correctness and logic errors
   - Code style and readability
   - Test coverage
   - Documentation updates
3. **Author** addresses all comments before merge.
4. **Reviewer** approves and merges using "Squash and merge" (preferred).

## Running Tests

```bash
# Run all tests
pytest

# Run with coverage
pytest --cov=src tests/

# Run a specific test file
pytest tests/test_specific.py

# Run linting
black --check .
flake8 src/ tests/
```

## How to Report an Issue

1. Check if the issue already exists in [Issues](https://github.com/WeichenZhao1996/lab-template/issues).
2. Use the appropriate template (Bug Report or Feature Request).
3. Provide as much detail as possible.

## How to Submit a Pull Request

1. Follow the GitHub Flow described above.
2. Use the PR template — fill in all sections.
3. Ensure the checklist item **"I have ensured I am not developing directly on main"** is checked.
4. Link any related issues using `Closes #123` or `Related to #123`.

## Pre-push Hook (Recommended)

To catch issues before pushing, install our pre-push hook:

```bash
# From the repository root:
cp scripts/pre-push .git/hooks/pre-push
```

On Windows (PowerShell):
```powershell
Copy-Item scripts/pre-push .git/hooks/pre-push
```

This will run linting and tests automatically before every `git push`, preventing broken code from reaching GitHub.

## Questions?

Contact WeichenZhao at zhaoweichen@nankai.edu.cn or open a [Discussion](https://github.com/WeichenZhao1996/lab-template/discussions).
