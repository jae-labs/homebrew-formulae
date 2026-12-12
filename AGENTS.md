# AGENTS.md

## Overview

- Homebrew tap (`jae-labs/formulae`) containing Ruby formulae (e.g., `flashcards.rb`) for JAE Labs tools.

## Commands

- `brew audit --strict --online ./<formula>.rb` — audit a formula locally (if Homebrew is installed)
- `ruby -c *.rb` — syntax-check Ruby formulae

## Constraints

- Formulae are updated automatically by release CI in upstream repos; avoid manual version/SHA edits unless fixing a broken release or template issue.
- Preserve checksum verification (`sha256`) and Homebrew formula conventions; never weaken or remove integrity checks.
- All code changes must go through a pull request with passing CI checks; merge only after CI passes.
- Update affected docs and CI workflows in the same change when needed.

## Testing

Follow the [JAE Labs testing guidelines](https://github.com/jae-labs/.github/blob/main/AGENTS.md#testing).

## Engineering Principles & Org Standards

Follow the shared JAE Labs [engineering principles](https://github.com/jae-labs/.github/blob/main/AGENTS.md#engineering-principles), [CI and security](https://github.com/jae-labs/.github/blob/main/AGENTS.md#ci-and-security), [dependencies and releases](https://github.com/jae-labs/.github/blob/main/AGENTS.md#dependencies-and-releases), and [pull request rules](https://github.com/jae-labs/.github/blob/main/AGENTS.md#pull-requests).
