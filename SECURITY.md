# Security Policy

## Reporting a Vulnerability

If you discover a security vulnerability in this project, please **do not** open a public issue.

Instead, please report it privately by emailing:

- **[PI Name]** at [pi-email@university.edu]

Please include the following in your report:

- A detailed description of the vulnerability
- Steps to reproduce the issue
- The affected version(s)
- Any potential mitigations you've identified

## What to Expect

1. **Acknowledgment**: We will acknowledge receipt of your report within 48 hours.
2. **Investigation**: We will investigate and determine the impact and severity.
3. **Resolution**: We will develop and test a fix.
4. **Disclosure**: Once the fix is released, we will publicly acknowledge your contribution (unless you prefer to remain anonymous).

## Supported Versions

Only the latest release and the `main` branch are actively supported with security updates.

| Version / Branch | Supported          |
| ---------------- | ------------------ |
| `main` branch    | :white_check_mark: |
| Latest release   | :white_check_mark: |
| Older releases   | :x:                |

## Security Best Practices for Contributors

- Never commit secrets, API keys, or credentials to the repository.
- Use environment variables (`.env` files, which are gitignored) for sensitive configuration.
- Review your diffs before committing to ensure no sensitive data is included.
- Keep dependencies up to date — Dependabot alerts are enabled on this repository.
