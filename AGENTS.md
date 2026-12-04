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
- Every time code changes, scan and update affected docs, tests, and CI workflows in the same change.
