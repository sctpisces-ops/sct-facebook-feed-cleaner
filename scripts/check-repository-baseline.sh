#!/usr/bin/env bash

set -euo pipefail

readonly required_files=(
  ".editorconfig"
  ".github/CODEOWNERS"
  ".github/ISSUE_TEMPLATE/bug_report.yml"
  ".github/ISSUE_TEMPLATE/config.yml"
  ".github/ISSUE_TEMPLATE/feature_request.yml"
  ".github/PULL_REQUEST_TEMPLATE.md"
  ".github/copilot-instructions.md"
  ".github/dependabot.yml"
  ".github/workflows/ci.yml"
  ".github/workflows/dependency-review.yml"
  ".gitignore"
  "CONTRIBUTING.md"
  "README.md"
  "SECURITY.md"
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    printf 'Missing required repository file: %s\n' "$file" >&2
    exit 1
  fi
done

if git grep -nI -E '[[:blank:]]+$' -- .; then
  printf 'Trailing whitespace detected in tracked files.\n' >&2
  exit 1
fi

if git grep -nI -E '^(<<<<<<<|=======|>>>>>>>)' -- .; then
  printf 'Merge conflict markers detected in tracked files.\n' >&2
  exit 1
fi

mapfile -d '' yaml_files < <(
  find .github -type f \( -name '*.yml' -o -name '*.yaml' \) -print0
)

ruby -e 'require "yaml"; ARGV.each { |file| YAML.parse_file(file) }' \
  "${yaml_files[@]}"

printf 'Repository baseline checks passed.\n'
