#!/bin/bash
set -euo pipefail

read -r -a packages <<< "${PACKAGES:?PACKAGES is empty}"
pythons=()
while IFS= read -r formula; do pythons+=("$formula"); done < <(brew deps --union --include-build --formula "${packages[@]}" | grep '^python@' || true)
if [ "${#pythons[@]}" -gt 0 ]; then
  brew install --overwrite "${pythons[@]}"
fi
brew install "${packages[@]}"
