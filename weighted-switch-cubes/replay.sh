#!/bin/sh
# SPDX-License-Identifier: MIT
set -eu
cd "$(dirname "$0")"
donor=${1:-../regs-hypergraph-switches}
donor="$(cd "$donor" && pwd)"
sha256sum -c SHA256SUMS
D="$(mktemp -d)"
trap 'rm -rf "$D"' EXIT HUP INT TERM
lp="$(cd "$donor" && lake env printenv LEAN_PATH)"
lean_bin="$(cd "$donor" && lake env which lean)"
"$lean_bin" --version
while IFS= read -r p; do
  name="$(basename "$p" .lean)"
  cp "$p" "$D/$name.lean"
  LEAN_PATH="$D:$lp" "$lean_bin" -j1 -DElab.async=false -DwarningAsError=true --root="$D" -o "$D/$name.olean" "$D/$name.lean"
done < modules.txt
LEAN_PATH="$D:$lp" "$lean_bin" -j1 -DElab.async=false -DwarningAsError=true --stdin < check_endpoints.lean
