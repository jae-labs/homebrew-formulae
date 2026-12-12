# AGENTS.md

## Overview

- Homebrew tap (`jae-labs/formulae`) containing Ruby formulae (e.g., `flashcards.rb`) for JAE Labs tools.

## Commands

- `brew audit --strict --online ./<formula>.rb` — audit a formula locally (if Homebrew is installed)
- `ruby -c *.rb` — syntax-check Ruby formulae

## Constraints

- Formulae are updated automatically by release CI in upstream repos; avoid manual version/SHA edits unless fixing a broken release or template issue.
- Preserve checksum verification (`sha256`) and Homebrew formula conventions; never weaken or remove integrity checks.
- Update affected docs and CI workflows in the same change when needed.

## Testing

Follow the [JAE Labs testing guidelines](https://github.com/jae-labs/.github/blob/main/AGENTS.md#testing).

- Treat release integrity, the installed executable, and formula behavior as the test boundaries; Ruby line coverage is not a useful quality target for this declarative tap.
- Shared CI checks syntax, verifies both macOS release checksums and applicable provenance, audits the formula, and smoke-tests a trusted package when stable attested release assets change.
- The smoke test uses an independently generated trusted formula, not arbitrary PR formula install logic. When changing install or test logic, verify the reviewed formula on a disposable macOS environment with `brew install` and `brew test`; record the architecture and expected version.

## Engineering Principles & Org Standards

Follow the shared JAE Labs [engineering principles](https://github.com/jae-labs/.github/blob/main/AGENTS.md#engineering-principles), [CI and security](https://github.com/jae-labs/.github/blob/main/AGENTS.md#ci-and-security), [dependencies and releases](https://github.com/jae-labs/.github/blob/main/AGENTS.md#dependencies-and-releases), and [pull request rules](https://github.com/jae-labs/.github/blob/main/AGENTS.md#pull-requests).
