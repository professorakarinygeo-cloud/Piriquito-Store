#!/usr/bin/env bash
set -euo pipefail
# Run manually only on a machine you own or have permission to use. Never in GitHub Actions.
if [[ -n "${CI:-}" ]]; then echo 'Mining in CI is disabled'; exit 1; fi
: "${POOL_URL:?Set authorized Bitcoin SHA256 pool URL}"
: "${POOL_USER:?Set pool worker account}"
command -v minerd >/dev/null || { echo 'Install CPUMiner from https://github.com/pooler/cpuminer first'; exit 1; }
read -r -p 'Start CPU mining on this authorized machine? [yes/no] ' answer
[[ "$answer" == yes ]] || exit 0
exec minerd -a sha256d -o "$POOL_URL" -u "$POOL_USER" -p "${POOL_PASSWORD:-x}" -t 1
