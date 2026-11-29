# Branch Protection Note

## Platform Limitation

This repository is **private** and on the **GitHub Free plan**. As a result, **branch protection rules cannot be set via the GitHub API or UI** for the `main` branch — these settings are grayed out and inaccessible.

## What We Do Instead

Although the platform cannot enforce branch protection automatically, our team follows these **strict manual rules** as documented in [CONTRIBUTING.md](CONTRIBUTING.md):

1. **No direct pushes to `main`** — All changes MUST go through feature branches + Pull Requests.
2. **All PRs require at least one review** from the PI (`@lab-pi-username`) or a designated reviewer.
3. **CI checks must pass** before merging (enforced by the [CI workflow](.github/workflows/ci.yml)).
4. **CODEOWNERS** ([CODEOWNERS](CODEOWNERS)) ensures that every PR automatically requests review from the PI.

## Future Upgrade

When the lab upgrades to GitHub Team/Enterprise, or when this repository is made public, the following branch protection rules should be enabled on `main`:

- ✅ Require a pull request before merging
- ✅ Require approvals (at least 1)
- ✅ Require status checks to pass before merging (`CI / build`)
- ✅ Require conversation resolution before merging
- ✅ Do not allow bypassing the above settings

The PI can then configure these at:
**Settings → Branches → Branch protection rules → Add rule → Branch name pattern: `main`**

## Verification

To confirm the current platform limitation:
1. Go to the repository on GitHub.
2. Navigate to **Settings → Branches**.
3. If the "Branch protection rules" section is grayed out or shows an "Upgrade" prompt, the limitation is in effect.

---

*This file serves as documentation. The real enforcement comes from team culture and code review.*
