# MExpense

MExpense is a Flutter expense-tracking app that helps you record, view, and analyze income and expenses. It includes transaction management, summary cards, and analytics (category breakdown).

## Table of contents
- [About](#about)
- [Features](#features)
- [Screenshots](#screenshots)
- [Getting started](#getting-started)
	- [Prerequisites](#prerequisites)
	- [Install](#install)
	- [Run](#run)
- [Project structure](#project-structure)
- [Contributing](#contributing)

## About

MExpense demonstrates a small Flutter project structure using Riverpod for state management and local SQLite persistence (`sqflite`).

## Features

- Create, view, and delete transactions
- Filter transactions (7 days / 30 days / all)
- Summary cards for income and expense
- Category breakdown via a pie chart
- Local SQLite persistence using `sqflite`

## Screenshots

The screenshots below are stored in `assets/screenshots/`.

![Home screen showing balance, income, expense, and transaction list](assets/screenshots/home.jpg)

![Add transaction screen showing transaction form fields](assets/screenshots/addTransaction.jpg)

![Analytics screen showing expense chart and category breakdown](assets/screenshots/analytics.jpg)

## Getting started

### Prerequisites

- Flutter SDK (check `environment` in `pubspec.yaml`)
- Android Studio / Xcode or a configured device/emulator
- `flutter` command available on your PATH

### Install

1. Clone the repository and open it in your editor:

```bash
git clone <repo-url>
cd mexpense
```

2. Install dependencies:

```bash
flutter pub get
```

### Run

- Run on the default device:

```bash
flutter run
```

- Run tests:

```bash
flutter test
```

- Build an Android release:

```bash
flutter build apk --release
```

## Project structure (high level)

- `lib/main.dart` — app entry point
- `lib/core/` — app-wide utilities (theme, DI providers, DB helper)
	- `lib/core/db/database_helper.dart` — SQLite helper using `sqflite` and `package:path`
- `lib/features/transactions/` — transactions feature
	- `data/` — local datasource, models, repository
	- `domain/` — entities, usecases, repository interfaces
	- `presentation/` — UI, screens, widgets, Riverpod providers
- `assets/` — images and logos

## Contributing

Contributions are welcome. Suggested steps:

1. Fork and create a feature branch.
2. Run the app and tests locally.
3. Submit a pull request with a concise description and motivation.
Add a `CONTRIBUTING.md` in `.github/` or `docs/` if you want a more detailed workflow.
