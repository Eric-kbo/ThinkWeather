# ThinkWeather Architecture

## Top-Level Principle

ThinkWeather must be built as a weather-first product with provider-decoupled architecture.

Neither a single map provider nor a single weather provider may leak into the UI layer as a hard dependency.

## Repository Layout

```text
ThinkWeather/
  android/
  ios/
  lib/
  test/
  web/
  windows/
  server/
  docs/
  ai-loop/
  README.md
  AGENTS.md
  CLAUDE.md
```

## Flutter App Layout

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

## Layer Rules

UI flow should follow:

`features UI -> feature state/view model -> domain use case -> repository/service -> provider adapter -> external SDK/API`

### Hard Rules

- UI does not call third-party APIs directly
- UI does not parse provider-specific payloads
- use cases operate on unified entities
- repositories and services normalize external responses
- provider-specific models stay behind adapter boundaries

## Domain Modules

### weather

- current weather
- hourly forecast
- daily forecast
- minute precipitation
- air quality
- weather alerts

### map

- geocoding
- reverse geocoding
- route planning
- map viewport and layer state

### route_weather

- route polyline processing
- route sampling
- ETA estimation
- sampled-point weather lookup
- route risk scoring
- route summary generation

### city

- city search
- saved cities
- recent cities

### settings

- unit preferences
- notification preferences
- provider strategy configuration

## Provider Abstraction

### Map Provider Interface

Supported by adapters such as:

- AMap
- Baidu Map
- Google Maps
- Apple Map

### Weather Provider Interface

Supported by adapters such as:

- QWeather
- Caiyun
- AMap Weather
- Baidu Weather
- Google Weather

## Route Weather Core Logic

1. get route from a map provider
2. decode and normalize route geometry
3. sample route points by distance or ETA interval
4. estimate arrival time for each sampled point
5. query weather for each sampled point at estimated arrival time
6. compute route weather summary and risk level

## Backend Responsibility

The backend should eventually own:

- provider orchestration
- cache strategy
- request signing and key management
- route weather aggregation
- risk scoring evolution
- fallback rules across providers

## Mobile Responsibility

The mobile app should own:

- presentation
- local settings
- route query UX
- caching of user state
- explanation and display of route weather outputs

## Reuse From `cigar-hub-M`

Reuse:

- Riverpod
- go_router
- Dio
- theme tokens
- modular l10n split
- `ai-loop` workflow

Do not reuse as-is:

- business features
- auth-specific assumptions
- old API response conventions
- visual branding
