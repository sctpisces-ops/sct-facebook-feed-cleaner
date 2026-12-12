# Copilot instructions for this repository

## Repository context

This repository is currently a documentation and automation scaffold, not a
runnable application. Do not assume a language, framework, package manager,
deployment target, or runtime. Inspect the actual tree before proposing a stack.

## Required engineering practices

- Make small, reviewable, repository-specific changes.
- Keep existing behavior unless the task explicitly changes it.
- Do not add application scaffolding, deployment configuration, or dependencies
  without a concrete requirement.
- Do not read, print, copy, or commit credentials, private data, `.env` values,
  private keys, or production logs.
- Pin third-party GitHub Actions to full commit SHAs.
- Use the minimum `permissions` required by each Actions job.
- Do not upload artifacts unless a concrete consumer and retention policy exist.
- Keep GitHub issue and pull request content free of sensitive data.
- Treat release, deployment, publication, secret, and branch-protection changes
  as explicit, separately authorized operations.

## Validation

Run:

```bash
bash scripts/check-repository-baseline.sh
```

When an application stack is introduced, add its exact deterministic format,
lint, type, test, and build commands here and to CI.

## Contribution boundaries

Follow `CONTRIBUTING.md` and `SECURITY.md`. Update the README and governance
files when repository structure or supported tooling changes.
