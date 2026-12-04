# Southsea Cinema

A Flutter app for browsing films, viewing screening information, booking tickets, and managing a basket. The app also saves settings and completed bookings.

## Features

- Browse available films and view their details.
- View film screening times, age ratings, and ticket prices.
- Select ticket quantities and add bookings to a basket.
- Review basket items and calculate the total price.
- View saved bookings.
- Save application settings and preferences on the device.
- Switch between light and dark themes.
- Load film information from a bundled JSON asset.

## Platform

The app is designed for Flutter Web and can be run in Chrome or Edge. The layout is designed mobile-first and can be tested using the browser's mobile device emulation tools.

## Getting started

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) with the required toolchain set up.
- Chrome or Edge.
- Git.

### Clone

```bash
git clone https://github.com/sharpewilliam/southsea_cinema.git
cd southsea_cinema
```

### Install dependencies

```bash
flutter pub get
```

### Run

To run the application in Chrome:

```bash
flutter run -d chrome
flutter run -d edge
```

## Tests

Run the automated unit and widget tests with:

```bash
flutter test
flutter test --coverage
```

## Project structure

- `lib/models/` holds the data classes used by the application.
- `lib/repositories/` handles loading film data and managing application data.
- `lib/database/` handles local database storage for saved bookings.
- `lib/views/` holds the home, basket and settings views.
- `lib/widgets/` holds reusable interface components.
- `assets/data/` contains the bundled film information.
- `assets/images/` contains film poster images.
- `test/` contains the automated tests, organised around the application code.