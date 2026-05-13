# ThinkWeather Data Model

## Goal

All map and weather providers must be normalized into unified domain entities before business logic or UI consumes them.

## Core Enums

```dart
enum WeatherRiskLevel { low, medium, high, severe }
enum TravelMode { driving, cycling, walking }
enum WeatherCondition {
  clear,
  cloudy,
  overcast,
  lightRain,
  moderateRain,
  heavyRain,
  thunderstorm,
  snow,
  fog,
  haze,
  unknown,
}
```

## Core Entities

```dart
class GeoPoint {
  final double lat;
  final double lng;
}

class WeatherNow {
  final double temperatureC;
  final double feelsLikeC;
  final WeatherCondition condition;
  final int humidity;
  final double windSpeedKph;
  final String windDirection;
  final double visibilityKm;
  final int? aqi;
  final DateTime observedAt;
}

class HourlyForecastItem {
  final DateTime time;
  final WeatherCondition condition;
  final double temperatureC;
  final int precipitationProbability;
  final double precipitationMm;
  final double windSpeedKph;
}

class DailyForecastItem {
  final DateTime date;
  final WeatherCondition dayCondition;
  final WeatherCondition nightCondition;
  final double minTempC;
  final double maxTempC;
  final int precipitationProbability;
}

class WeatherAlert {
  final String id;
  final String title;
  final String severity;
  final String source;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String description;
}

class CityWeatherSnapshot {
  final String cityId;
  final String cityName;
  final WeatherNow current;
  final List<HourlyForecastItem> hourly;
  final List<DailyForecastItem> daily;
  final List<WeatherAlert> alerts;
}

class PlannedRoute {
  final String routeId;
  final TravelMode mode;
  final double distanceKm;
  final int durationMinutes;
  final List<GeoPoint> polyline;
}

class RouteWeatherSegment {
  final int index;
  final double distanceFromStartKm;
  final int etaMinutes;
  final GeoPoint point;
  final WeatherNow weather;
  final WeatherRiskLevel riskLevel;
  final String? riskReason;
}

class RouteWeatherSummary {
  final String routeId;
  final double distanceKm;
  final int durationMinutes;
  final WeatherRiskLevel riskLevel;
  final String mainRisk;
  final String summaryText;
  final List<RouteWeatherSegment> segments;
}
```

## Normalization Rules

1. coordinates must use one unified app-level convention per layer boundary
2. units must be normalized before UI rendering
3. provider-specific weather codes must map into shared `WeatherCondition`
4. missing optional fields must degrade gracefully
5. route weather segments must represent weather at arrival time, not only query time
