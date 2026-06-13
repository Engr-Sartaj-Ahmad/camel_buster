# Camel Buster

Free football streaming app built with Flutter. Beats Camel Live in performance, UI/UX, and has zero cost.

## Features

- **Live Matches**: Real-time scores with 30s auto-refresh
- **Stream Player**: Live streams + highlights switcher
- **Fixtures**: 14-day calendar with league grouping
- **Standings**: Full league tables with Champions/Europa/Relegation zones
- **News**: RSS aggregation from BBC, ESPN, Sky Sports
- **Offline Mode**: Full cache support with Hive
- **Zero Cost**: 3 free APIs with intelligent failover

## Architecture

```
lib/
├── core/          # Constants, errors, network, router, utils
├── features/      # Home, Match Detail, Fixtures, Standings, News, Settings
│   ├── data/      # Models, datasources, repositories
│   ├── domain/    # Entities, repositories, usecases
│   └── presentation/  # Providers, screens, widgets
└── shared/        # Services, widgets
```

## State Management

Provider (ChangeNotifier) - No StatefulWidget classes, clean separation

## APIs Used

| API | Free Tier | Purpose |
|-----|-----------|---------|
| API-Sports | 100 req/day | Primary data source |
| AllSportsAPI | 100 req/min | Fallback + highlights |
| Football-Data | 10 req/min | Backup data |

## Setup

```bash
flutter pub get
flutter run
```

## Build

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```
