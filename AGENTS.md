# ThinkWeather Agent Entry

This file is a lightweight entrypoint for all coding agents.

The project rules themselves are not maintained here. The single source of truth is the combination of `docs/` and `ai-loop/`.

## Read Order

Before starting any task, read in this order:

1. `/docs/PRODUCT.md`
2. `/docs/ROADMAP.md`
3. `/docs/ARCHITECTURE.md`
4. `/docs/API_SPEC.md`
5. `/docs/ACCEPTANCE.md`
6. `/ai-loop/common.md`
7. `/ai-loop/improve.md`
8. One task-specific rule:
   - product or design work: `/ai-loop/product.md`
   - implementation work: `/ai-loop/dev.md`
   - testing or verification: `/ai-loop/test.md`
   - code review: `/ai-loop/review.md`
   - review arbitration: `/ai-loop/judge.md`

## Core Principles

1. ThinkWeather is weather-first, not map-first.
2. The first launch region is mainland China.
3. The app must remain ad-free.
4. Map providers and weather providers must stay decoupled.
5. UI must never call third-party SDKs or APIs directly.
6. Do not expand MVP scope without explicit approval.
7. Every user-facing flow must have loading, error, and empty states.
8. All user-facing strings must support localization.
9. API keys must never be hardcoded.
10. Prefer small, composable changes over broad speculative work.
