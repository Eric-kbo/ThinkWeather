# ThinkWeather Acceptance

## Global Engineering Acceptance

Every completed feature must satisfy all of the following:

- architecture boundaries are preserved
- no third-party SDK or API call is made directly from UI
- no user-facing string is hardcoded without localization support
- loading, error, and empty states exist where relevant
- changed code is scoped to the requested task
- no API key is committed
- no obvious dead code, TODO placeholders, or speculative stubs remain

## Mobile Code Acceptance

- single files should stay reasonably small and focused
- complex widgets should be split into feature or shared components
- state transitions should be explicit and testable
- provider-specific payloads must not leak into widgets

## Product Acceptance For MVP

### Weather Home

- user can understand current weather quickly
- user can identify short-term rain expectation
- alert presence is visible when applicable

### City Weather

- user can search a city
- user can open city weather detail
- hourly and daily forecasts are readable

### Route Weather

- user can provide origin and destination
- user can receive route weather summary
- summary identifies main risk clearly
- route risk is based on route timing, not only current weather

## Done Criteria For A Task

1. the requested scope is implemented
2. the implementation matches the relevant docs
3. validation steps are run when possible
4. changes, risks, and follow-up notes are summarized
