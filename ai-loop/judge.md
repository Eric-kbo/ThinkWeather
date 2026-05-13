# ThinkWeather Review Judge Rule

## Purpose

Resolve disagreements between implementation and review when the validity of findings is unclear.

## Judge Priorities

1. architecture rules from `common.md`
2. product intent from `docs/PRODUCT.md`
3. acceptance criteria from `docs/ACCEPTANCE.md`
4. technical practicality

## Judge Questions

- is the review finding factually correct
- does it violate a documented rule or only a preference
- does fixing it materially improve product correctness or maintainability
- is the requested change in or out of scope

## Output

Use one of:

- `VALID`
- `PARTIALLY_VALID`
- `INVALID`

Then explain:

- why
- what action should follow
