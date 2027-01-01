# Copilot instructions

Follow repository-specific guidance, including applicable `AGENTS.md` files and the README's setup and testing instructions.

## Fast bug fixes

- Start by reproducing the bug and confirming expected versus actual behavior; inspect the relevant code, tests, and repository guidance.
- Trace the root cause and make the smallest safe change that follows existing patterns.
- Add or update a focused regression test, then run the narrowest relevant tests and checks. Report checks that could not be run.
- Avoid unrelated refactors, unnecessary dependencies, hidden errors, and behavior changes beyond the fix.
- Summarize the fix, verification, and any remaining uncertainty.
