#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
python="${PYTHON:-python3}"
"$python" tests/mock_board.py "$work/url" &
server=$!
cleanup() { kill "$server" 2>/dev/null || true; wait "$server" 2>/dev/null || true; rm -rf "$work"; }
trap cleanup EXIT
for ((i=0; i<100; i++)); do
  [[ -s "$work/url" ]] && break
  sleep .05
done
export RBB_FIXTURE_URL="$(cat "$work/url")"
languages=("$@")
if (( ${#languages[@]} == 0 )); then languages=(typescript python go rust); fi
for language in "${languages[@]}"; do
  case "$language" in
    typescript) node tests/typescript.cjs ;;
    python) PYTHONPATH="$PWD/clients/python" "$python" tests/python_client.py ;;
    go) (cd clients/go && go test -count=1 -v ./...) ;;
    rust) cargo test --manifest-path clients/rust/Cargo.toml --test contract ;;
    *) printf 'Unknown language: %s\n' "$language" >&2; exit 2 ;;
  esac
done
