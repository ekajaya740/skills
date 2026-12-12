# Changelog

All notable changes to the `ai-data-extraction` skill are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and
the version in this file matches the `version` field in `SKILL.md`.

## [0.1.0] - 2026-12-12

### Added

- Wrapper for the upstream `sybil-solutions/ai-data-extraction` toolkit, which
  was already cloned for local use: `scripts/install-toolkit.sh` clones it to
  `~/.local/share/ai-data-extraction` or fast-forwards that clone, and
  `SKILL.md` states the extract → scrub → generate-skills flow.
- Nothing upstream is vendored. The toolkit's README stays the source of truth
  for per-extractor flags.
