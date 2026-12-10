# Worked release examples

These are original teaching examples. Each row starts independently at a stable `1.2.0`.

| Commit | Verified effect | Recommendation | Sources |
|---|---|---|---|
| `fix(export): preserve accented names` | CSV export now preserves names it previously corrupted. | `1.2.1` · Fixed | [Conventional Commits 1.0.0][cc] · [SemVer 2.0.0 §6][semver] · [Keep a Changelog 2.0.0][guide] |
| `refactor(export): register JSON writer` | A new public `--format json` option works alongside CSV. The diff establishes the feature. | `1.3.0` · Added | [Conventional Commits 1.0.0][cc] · [SemVer 2.0.0 §7][semver] · [Keep a Changelog 2.0.0][guide] |
| `feat(cli)!: remove --json shorthand` | Existing scripts using `--json` fail. The replacement is `--format json`. | `2.0.0` · Removed | [Conventional Commits 1.0.0][cc] · [SemVer 2.0.0 §8][semver] · [Keep a Changelog 2.0.0][guide] |

The original changelog example below renders the third row. Its version comes from [SemVer 2.0.0 §8][semver], its breaking signal from [Conventional Commits 1.0.0][cc], and its layout and comparison links from the [Keep a Changelog 2.0.0 upstream example][changelog].

```markdown
## [Unreleased]

## [2.0.0] - 2026-12-02

### Removed

- **Breaking:** The export command no longer accepts `--json`. Update scripts to use `--format json`.

[Unreleased]: https://github.com/example/tool/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/example/tool/compare/v1.2.0...v2.0.0
```

[cc]: conventional-commits.md
[semver]: semver.md
[guide]: https://keepachangelog.com/en/2.0.0/
[changelog]: keep-a-changelog.md
