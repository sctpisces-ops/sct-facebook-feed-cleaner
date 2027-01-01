# Copilot instructions

Follow repository-specific guidance, including applicable `AGENTS.md` files and the README's setup and testing instructions.

## Fast bug fixes

- Start by reproducing the bug and confirming expected versus actual behavior; inspect the relevant code, tests, and repository guidance.
- Trace the root cause and make the smallest safe change that follows existing patterns.
- Add or update a focused regression test, then run the narrowest relevant tests and checks. Report checks that could not be run.
- Avoid unrelated refactors, unnecessary dependencies, hidden errors, and behavior changes beyond the fix.
- Summarize the fix, verification, and any remaining uncertainty.

## Feature development

- Translate the request into observable behavior and acceptance criteria; surface material ambiguity before choosing among incompatible approaches.
- Read the relevant architecture, repository guidance, and existing tests first. Reuse established interfaces and patterns rather than duplicating systems.
- Implement the smallest complete, maintainable change. Preserve compatibility and unrelated behavior; add dependencies only when necessary.
- Cover the end-to-end user flow and relevant validation, loading, empty, error, accessibility, authorization, privacy, and security cases.
- Add focused tests for core behavior and important failure paths. Run the narrowest relevant checks, then broader checks when practical; report anything not run.
- Update documentation, configuration, or data migrations when the feature changes them. Review the final diff for scope, security, and unresolved assumptions before reporting the result.