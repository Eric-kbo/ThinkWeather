# ThinkWeather API Spec

## Goal

Define a stable contract between client and backend aggregation services.

The mobile app should not be aware of raw third-party weather or map response formats.

## Base Principles

- JSON over HTTPS
- stable normalized response shapes
- explicit error messages
- backend hides provider-specific details

## Current Weather

### Request

`GET /api/weather/current?lat=31.2304&lng=121.4737`

### Response

```json
{
  "data": {
    "temperatureC": 26,
    "feelsLikeC": 28,
    "condition": "cloudy",
    "humidity": 72,
    "windSpeedKph": 12,
    "windDirection": "NE",
    "visibilityKm": 8,
    "aqi": 45,
    "observedAt": "2026-05-13T10:00:00+08:00"
  }
}
```

## City Search

### Request

`GET /api/cities/search?q=shanghai`

### Response

```json
{
  "data": [
    {
      "cityId": "shanghai",
      "cityName": "Shanghai",
      "provinceName": "Shanghai",
      "countryCode": "CN",
      "lat": 31.2304,
      "lng": 121.4737
    }
  ]
}
```

## City Weather

### Request

`GET /api/weather/city?cityId=shanghai`

### Response

```json
{
  "data": {
    "cityId": "shanghai",
    "cityName": "Shanghai",
    "current": {},
    "hourly": [],
    "daily": [],
    "alerts": []
  }
}
```

## Route Planning

### Request

`POST /api/routes/plan`

```json
{
  "origin": {
    "lat": 39.9042,
    "lng": 116.4074,
    "name": "Beijing"
  },
  "destination": {
    "lat": 39.3434,
    "lng": 117.3616,
    "name": "Tianjin"
  },
  "mode": "driving",
  "departureTime": "now"
}
```

### Response

```json
{
  "data": {
    "routeId": "route_001",
    "mode": "driving",
    "distanceKm": 136,
    "durationMinutes": 128,
    "polyline": [
      { "lat": 39.9042, "lng": 116.4074 }
    ]
  }
}
```

## Route Weather

### Request

`POST /api/route-weather`

```json
{
  "origin": {
    "lat": 39.9042,
    "lng": 116.4074,
    "name": "Beijing"
  },
  "destination": {
    "lat": 39.3434,
    "lng": 117.3616,
    "name": "Tianjin"
  },
  "mode": "driving",
  "departureTime": "now"
}
```

### Response

```json
{
  "data": {
    "routeId": "route_001",
    "distanceKm": 136,
    "durationMinutes": 128,
    "riskLevel": "medium",
    "mainRisk": "rain",
    "summaryText": "Moderate rain is expected around minute 42 and may last about 28 minutes.",
    "segments": [
      {
        "index": 1,
        "distanceFromStartKm": 30,
        "etaMinutes": 28,
        "point": {
          "lat": 39.72,
          "lng": 116.88
        },
        "weather": {
          "temperatureC": 22,
          "feelsLikeC": 22,
          "condition": "lightRain",
          "humidity": 84,
          "windSpeedKph": 14,
          "windDirection": "NE",
          "visibilityKm": 7,
          "aqi": 38,
          "observedAt": "2026-05-13T16:20:00+08:00"
        },
        "riskLevel": "low",
        "riskReason": "Light rain with moderate visibility reduction."
      }
    ]
  }
}
```

## Error Shape

```json
{
  "error": {
    "code": "provider_unavailable",
    "message": "Weather provider is temporarily unavailable."
  }
}
```
