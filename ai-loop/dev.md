# ThinkWeather Development Rule

## Use This File For

- implementation
- refactoring
- wiring app structure
- provider integration

## Development Workflow

1. read `common.md` and `improve.md`
2. identify affected layers
3. map the dependency chain before editing
4. implement the smallest sound version
5. validate and summarize

## Architecture Expectations

Prefer this flow:

`widget/page -> feature state/view model -> use case -> repository/service -> provider adapter`

Avoid:

- widget -> HTTP client
- widget -> map SDK
- widget -> weather SDK
- use case -> raw provider JSON

## Feature Boundaries

Expected feature modules:

- `weather`
- `map`
- `route_weather`
- `city`
- `alerts`
- `settings`

Do not invent new top-level product modules casually.

## Provider Rules

- every new provider integration must define a clear interface
- every provider adapter must normalize units and condition codes
- fallback behavior should be declared when a provider fails

## State Rules

- state should be explicit
- loading, success, empty, and error should be modelled intentionally
- route weather state should preserve user input across failures when practical

## Validation

Run what is appropriate for the changed scope when available:

- `flutter analyze`
- `flutter test`

If validation cannot be run, say so clearly.
