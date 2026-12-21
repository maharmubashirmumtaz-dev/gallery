#!/usr/bin/env bash

set -euo pipefail

if ! command -v copilot >/dev/null 2>&1; then
  echo "Copilot CLI is not installed or is not in PATH." >&2
  exit 127
fi

exec copilot \
  --prompt "Security and error repair mode for the current repository:
1. Inspect the current git diff and existing build/test/lint configuration.
2. Reproduce concrete build, test, lint, and security failures.
3. Fix only high-confidence, repository-local issues.
4. Use focused tests and the smallest relevant validation commands.
5. Never expose or commit secrets, delete directories, reset unrelated work,
   weaken security controls, or commit/push/merge changes.
6. Preserve existing behavior and add focused regression tests for fixed defects.
7. Stop after verified fixes or clearly report external/network/authentication blockers.
At completion, summarize only changed behavior and unresolved blockers." \
  --autopilot \
  --assisted-approval \
  --sandbox on \
  --max-autopilot-continues 5 \
  --output-format text
