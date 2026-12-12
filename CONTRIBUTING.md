# Contributing

## Before starting

Search existing issues and pull requests before opening a new one. Keep changes
focused, and never commit credentials, personal data, generated secrets, or
production configuration.

This repository currently has no application stack. When adding one:

1. Use maintained dependencies and commit the relevant lockfile.
2. Document supported runtime versions and exact setup commands.
3. Add deterministic lint, test, and build commands to CI.
4. Update this file, the README, Dependabot, and the `.gitignore` for the stack.
5. Keep third-party GitHub Actions pinned to full commit SHAs.

## Validation

Run the stack-neutral repository check before submitting a change:

```bash
bash scripts/check-repository-baseline.sh
```

Once application code exists, also run all documented format, lint, type,
unit, integration, and build checks.

## Pull requests

- Branch from the current default branch.
- Keep commits reviewable and use a clear title.
- Explain the user-facing behavior, risk, and validation performed.
- Include tests for behavior changes and regressions.
- Do not modify deployment settings, workflows, or secrets unless the task
  explicitly requires them.
- Resolve all required reviews and checks before merge.

## Reporting problems

Use the issue forms for reproducible bugs and feature proposals. Follow
[SECURITY.md](SECURITY.md) for vulnerabilities rather than disclosing them
publicly.
