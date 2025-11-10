#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EXAMPLE_DIR="${ROOT}/example_site"

if ! command -v bundle >/dev/null 2>&1; then
  echo "Bundler is required to build the example site." >&2
  exit 1
fi

pushd "${EXAMPLE_DIR}" >/dev/null
bundle install --quiet
bundle exec jekyll build --trace
popd >/dev/null

