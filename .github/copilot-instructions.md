# Security and error-fix mode

When asked to fix security findings or errors:

- Start with the smallest reproduction or focused failing check.
- Fix high-confidence issues first. Do not report speculative vulnerabilities as confirmed.
- Never commit, push, merge, or publish changes unless the user explicitly requests it.
- Never delete directories, reset or revert unrelated work, or modify credentials or secrets.
- Do not weaken authentication, authorization, sandboxing, validation, or network controls.
- Prefer the repository's existing test, lint, and build commands.
- Add focused regression tests for behavior that is newly fixed.
- Validate the result and stop when no actionable issue remains.
- Report blocked validation clearly instead of claiming success.
