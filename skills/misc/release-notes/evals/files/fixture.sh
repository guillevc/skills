#!/bin/sh
# Usage: sh fixture.sh <feature|maintenance|handoff> <empty-dir>
set -eu
mkdir -p "$2"
cd "$2"
git init -q -b main
git config user.name Tester
git config user.email test@example.invalid
git config core.hooksPath /dev/null
git config commit.gpgsign false
git config tag.gpgsign false
printf 'export const pageSize = 10;\n' > options.ts
printf '# Changelog\n\n## [Unreleased]\n\n## [1.2.0] - 2026-03-01\n\n### Added\n\n- List items by page.\n' > CHANGELOG.md
git add .
git commit -qm 'feat: list items by page'
git tag v1.2.0
if [ "$1" = feature ] || [ "$1" = handoff ]; then
  printf 'export const darkTheme = true;\n' >> options.ts
  git commit -qam 'feat: add dark theme'
  git revert --no-edit HEAD >/dev/null
  printf 'export const pageSizes = [10, 25];\n' >> options.ts
  git commit -qam 'refactor: collect supported page sizes'
  if [ "$1" = handoff ]; then
    awk '{print} $0 == "## [Unreleased]" {
      print "\n## [1.3.0] - 2026-03-02\n\n### Added\n\n- Choose a page size of 10 or 25 items."
    }' CHANGELOG.md > draft.md
    mv draft.md CHANGELOG.md
  fi
else
  printf 'name: checks\n' > ci.yml
  git add ci.yml
  git commit -qm 'ci: label the checks'
fi
