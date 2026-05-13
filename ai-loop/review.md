# ThinkWeather Review Rule

## Use This File For

- code review
- architecture review
- risk-focused review

## Review Priorities

1. broken architecture boundaries
2. wrong product behavior
3. route weather logic errors
4. missing states and resilience
5. maintainability problems

## Mandatory Checks

- no direct third-party SDK or API usage in UI
- no provider-specific payload leaking into widgets
- no hardcoded user-facing strings without localization
- route weather logic is based on route timing, not only current weather
- loading, error, and empty states are present where needed
- config and secrets are not hardcoded

## Output Shape

Use:

```text
## Review Findings

1. [severity] file/path: issue

## Open Questions

- question
```

If no findings are discovered, say so explicitly and mention residual risks or untested areas.
