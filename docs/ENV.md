# ThinkWeather Environment

## Rules

- never commit real keys
- keep secrets out of source files
- provide example values only
- mobile and server environments should be separated

## Candidate Variables

### Mobile

```text
APP_ENV=
API_BASE_URL=
MAP_DEFAULT_PROVIDER=
WEATHER_DEFAULT_PROVIDER=
```

### Server

```text
SERVER_PORT=
REDIS_URL=
POSTGRES_URL=

AMAP_API_KEY=
AMAP_SECURITY_CODE=
BAIDU_MAP_AK=
GOOGLE_MAPS_API_KEY=
APPLE_MAPKIT_KEY=

QWEATHER_API_KEY=
CAIYUN_API_KEY=
GOOGLE_WEATHER_API_KEY=
```

## Files

- `.env.example`
- `.env.mobile.example`
- `.env.server.example`

Real secret files must stay local and ignored by Git.
