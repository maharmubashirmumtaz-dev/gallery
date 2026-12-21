#!/data/data/com.termux/files/usr/bin/bash

set -euo pipefail

if [ -z "${PREFIX:-}" ] || [ "${TERMUX_VERSION:-}" = "" ]; then
  echo "This launcher is intended for Termux." >&2
  exit 2
fi

pkg update -y
pkg install -y nodejs git openssh curl

export EDITOR="${EDITOR:-nano}"
export TERM="${TERM:-xterm-256color}"

npm install -g @github/copilot

if ! command -v copilot >/dev/null 2>&1; then
  echo "Copilot CLI was not installed into Termux's PATH." >&2
  echo "Run: export PATH=\"\$PREFIX/bin:\$PATH\" && copilot" >&2
  exit 1
fi

exec copilot "$@"
