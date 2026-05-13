# ThinkWeather Test Rule

## Use This File For

- unit testing
- widget testing
- flow verification
- manual validation planning

## Priority

1. domain and use case logic
2. state or view model behavior
3. critical widgets
4. broader integration flows

## Minimum Things To Verify

### Weather Logic

- current weather success
- provider failure handling
- normalization of weather condition codes
- empty or partial data handling

### Route Weather Logic

- route query success
- sampling output shape
- ETA-based weather lookup logic
- risk scoring boundaries
- error handling when route or weather data is unavailable

### UI

- loading state appears
- error state is readable
- empty state is informative
- localized strings resolve correctly

## Test Naming

Use:

`given_<condition>_when_<action>_then_<result>`

## Notes

If a feature is hard to test, that is often a design signal that the business logic is too close to the UI.
