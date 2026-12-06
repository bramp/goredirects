# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Added
- Added SHA-pinned GitHub Release workflow (`.github/workflows/release.yml`) for `v*` tags.

### Changed
- Adopted hardened SHA-pinned GitHub Actions workflows, grouped Dependabot updates with release cooldowns, and unattended minor/patch Dependabot auto-merge.
- Upgraded Go to 1.27 and pinned development tools (`goimports`, `staticcheck`, `govulncheck`) via `go.mod` `tool` directives.
- Standardized `Makefile`, `.pre-commit-config.yaml`, and `README.md` badges (`pkg.go.dev` and CI status).
