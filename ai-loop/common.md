# ThinkWeather Common Rules

## Purpose

This file is the shared rule set for all agents working in ThinkWeather.

Entry files such as `AGENTS.md` and `CLAUDE.md` should stay small. The real rules live here and in the other files under `ai-loop/`.

## Project Context

- product type: weather-first map and route planning app
- first launch region: mainland China
- future direction: international-ready architecture
- business model: ad-free, likely free plus paid plan later
- main technical requirement: decouple map providers and weather providers

## Standard Read Order

1. `docs/PRODUCT.md`
2. `docs/ROADMAP.md`
3. `docs/ARCHITECTURE.md`
4. `docs/API_SPEC.md`
5. `docs/ACCEPTANCE.md`
6. `ai-loop/common.md`
7. `ai-loop/improve.md`
8. one role-specific rule file

## Default Workflow

1. understand the exact scope
2. inspect affected files and boundaries
3. prefer the smallest coherent change
4. preserve provider decoupling
5. validate when practical
6. summarize changes, validation, and risks

## Shared Hard Rules

### Product

- ThinkWeather is weather-first, not map-first
- route weather is a core differentiator, not a side widget
- do not expand MVP scope without approval

### Architecture

- UI must not call third-party SDKs or APIs directly
- provider-specific payloads must be normalized before use cases and UI
- map and weather integrations must sit behind adapters or repositories
- route weather must reason about arrival-time weather

### Flutter Direction

- Flutter stable
- `flutter_riverpod` for app state
- `go_router` for navigation
- `dio` for network access
- modular localization under `lib/l10n/locales/<lang>/<module>.dart`
- theme tokens under `lib/shared/themes/`

### Code Quality

- avoid hardcoded secrets
- avoid hardcoded user-facing strings
- avoid mixing app logic into widgets
- prefer explicit types over `dynamic`
- prefer reusable shared widgets for cross-feature components

### UX

- every user flow should have loading, error, and empty states where relevant
- route weather output must include clear summary text
- weather risk must be explainable, not only color-coded

## Repository Intent

This repository should be treated as a fresh product built on a reused engineering playbook, not as a direct fork of `cigar-hub-M`.
