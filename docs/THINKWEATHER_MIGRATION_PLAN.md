# ThinkWeather Migration Plan

## Goal

Reuse the proven engineering and AI-collaboration patterns from `E:\Git\cigar-hub-M` while avoiding direct reuse of domain-specific business code that does not fit a weather-first map product.

ThinkWeather should inherit:

- Flutter engineering discipline
- AI team workflow and entrypoint pattern
- Theme, routing, i18n, and state-management conventions

ThinkWeather should not inherit:

- Cigar/business-specific feature boundaries
- Auth-first assumptions
- Existing API response assumptions
- Brand-specific UI language

## Assessment Summary

### Safe To Reuse Directly

- `AGENTS.md` / `CLAUDE.md` as lightweight entry files
- `ai-loop/` folder strategy:
  - `common.md`
  - `improve.md`
  - `product.md`
  - `dev.md`
  - `test.md`
  - `review.md`
  - `judge.md`
- Flutter stack direction:
  - `flutter_riverpod`
  - `go_router`
  - `dio`
  - modular `l10n`
- Theme token approach in `lib/shared/themes/`
- Shared widget placement rules in `lib/shared/widgets/`

### Reuse With Changes

- `lib/` layered organization
- router setup
- storage and config patterns
- network client wrapper
- testing conventions
- localization module split

These should be adapted to ThinkWeather's weather/map provider architecture.

### Do Not Reuse As-Is

- feature modules under `lib/features/`
- current auth flow and auth event bus
- current datasource / response assumptions around existing business APIs
- current app theme branding and page composition
- any product-specific models, widgets, copy, or visual semantics

## Reuse Matrix

| Area | Source In `cigar-hub-M` | Reuse Decision | Notes |
| --- | --- | --- | --- |
| AI entry files | `AGENTS.md`, `CLAUDE.md` | Reuse structure | Keep files short and route agents into `ai-loop/` |
| Team rules | `ai-loop/*.md` | Reuse and rewrite | Keep role split, replace business-specific examples and constraints |
| App entry | `lib/main.dart`, `lib/app.dart` | Reuse pattern | Keep clean app bootstrap, router app shell, ProviderScope |
| State management | `flutter_riverpod` | Reuse | Good fit for route weather and provider switching |
| Routing | `go_router` | Reuse | Good fit for map, city, route, settings flows |
| Networking | `dio`, `ApiClient` pattern | Reuse with adaptation | Must support multiple map/weather adapters and caching |
| Storage | `shared_preferences`, `flutter_secure_storage` | Partial reuse | Useful for settings, saved cities, onboarding; auth assumptions likely unnecessary at MVP |
| Theme system | `shared/themes/` | Reuse with redesign | Keep tokenization, redesign weather visual language |
| l10n structure | `lib/l10n/locales/<lang>/<module>.dart` | Reuse | Strong fit for bilingual start |
| Feature structure | `lib/features/...` | Reuse concept only | Rebuild around weather/map domains |
| Existing business models | `data/`, `domain/`, business widgets | Do not reuse | Domain mismatch |

## Recommended ThinkWeather Repository Layout

```text
E:\Git\ThinkWeather
  android/
  ios/
  lib/
  test/
  web/
  windows/
  server/
  docs/
    THINKWEATHER_MIGRATION_PLAN.md
    PRODUCT.md
    ROADMAP.md
    ARCHITECTURE.md
    DATA_MODEL.md
    API_SPEC.md
    UI_GUIDE.md
    ACCEPTANCE.md
    ENV.md
  ai-loop/
    common.md
    improve.md
    product.md
    dev.md
    test.md
    review.md
    judge.md
  AGENTS.md
  CLAUDE.md
  README.md
```

## Recommended Flutter App Structure

```text
lib/
  main.dart
  app.dart
  core/
    config/
    network/
    router/
    storage/
    utils/
  data/
    models/
    repositories/
  domain/
    entities/
    usecases/
  features/
    weather/
    map/
    route_weather/
    city/
    alerts/
    settings/
  shared/
    themes/
    widgets/
  l10n/
    app_localizations.dart
    locales/
      en/
      zh/
```

## ThinkWeather Domain Adjustments

`cigar-hub-M` uses a useful layered shape, but ThinkWeather needs different boundaries.

ThinkWeather should introduce these core domains:

- `weather`
  - current weather
  - hourly forecast
  - daily forecast
  - minute precipitation
  - alerts
- `map`
  - geocoding
  - reverse geocoding
  - route planning
  - map layer state
- `route_weather`
  - route sampling
  - ETA-based weather lookup
  - route risk scoring
  - route weather summary generation
- `city`
  - saved cities
  - search history
  - city detail entrypoint
- `settings`
  - units
  - notification preferences
  - map provider preference
  - weather provider strategy

## Provider Architecture Changes

This is the biggest required change versus `cigar-hub-M`.

ThinkWeather must not bind UI directly to one weather API or one map SDK. The architecture should add provider adapters from day one.

Recommended backend/provider abstraction:

```text
MapProvider
  - AMapProvider
  - BaiduMapProvider
  - GoogleMapProvider
  - AppleMapProvider

WeatherProvider
  - QWeatherProvider
  - CaiyunProvider
  - AMapWeatherProvider
  - BaiduWeatherProvider
  - GoogleWeatherProvider
```

Recommended domain-facing services:

```text
MapService
WeatherService
RouteWeatherService
WeatherRiskScoringService
```

Rules:

- UI never calls third-party SDKs directly
- feature ViewModels never parse provider-specific payloads
- provider payloads are normalized before entering domain/usecase layers
- route weather logic must work from unified route and weather entities

## AI Team Rules To Port

### Keep

- single source of truth in `ai-loop/`
- role-based rules by task type
- mandatory read order before changes
- insistence on architecture boundaries
- requirement to update historical lessons in `improve.md`
- requirement to explain changed files, validation, and risk

### Rewrite

- examples referencing cigar-specific modules
- API assumptions about one response envelope
- review rules tied to rate/amount/market data
- theme rules tied to current brand language
- feature boundary tables

### Add For ThinkWeather

- weather-first product principle
- map provider and weather provider decoupling rule
- no direct SDK/API calls from UI
- every route-weather feature must reason about arrival-time weather, not only current weather
- weather risk outputs require loading, error, and empty states
- all new provider integrations must declare fallback behavior
- all map/weather keys must live in config or env files, never in code

## Suggested First Files To Create

Before writing product code, create these documents:

- `README.md`
- `AGENTS.md`
- `CLAUDE.md`
- `docs/PRODUCT.md`
- `docs/ROADMAP.md`
- `docs/ARCHITECTURE.md`
- `docs/DATA_MODEL.md`
- `docs/API_SPEC.md`
- `docs/UI_GUIDE.md`
- `docs/ACCEPTANCE.md`
- `docs/ENV.md`
- `ai-loop/common.md`
- `ai-loop/dev.md`
- `ai-loop/product.md`
- `ai-loop/test.md`
- `ai-loop/review.md`
- `ai-loop/judge.md`
- `ai-loop/improve.md`

## Migration Strategy

### Phase 1 - Rules and Skeleton

- create ThinkWeather docs and `ai-loop/`
- port the entrypoint pattern from `cigar-hub-M`
- define product boundaries before generating Flutter code

### Phase 2 - Clean Flutter Bootstrap

- initialize the Flutter app at the repository root
- adopt `riverpod + go_router + dio + l10n`
- add tokenized theme foundation
- add clean folder skeleton only

### Phase 3 - Domain Foundations

- define unified entities for weather, route, city, alert, and risk
- define provider interfaces
- define route-weather use case boundaries

### Phase 4 - MVP Build

- weather home
- city search/detail
- route weather result flow
- alerts and settings

## Recommended Non-Goals For Initial Migration

- do not port existing UI components from `cigar-hub-M`
- do not port auth-specific infrastructure unless a real ThinkWeather requirement appears
- do not prematurely build backend-specific assumptions into the mobile app
- do not introduce multiple map SDKs in the first coding step

## Decision

ThinkWeather should be treated as a fresh product built on top of a reused engineering playbook, not as a fork of `cigar-hub-M`.
