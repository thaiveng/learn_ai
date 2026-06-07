# AI Portfolio

A responsive Flutter portfolio app built with clean architecture patterns for web and mobile.

## Features

- Responsive layout for web, desktop, tablet, and mobile
- Clean architecture layers: domain, data, presentation, core
- Reusable widgets for project cards and section headers
- Hero section, skills, projects, and contact call-to-action

## Run

1. Install Flutter: https://flutter.dev/docs/get-started/install
2. Run the app:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```

## Project structure

- `lib/core` — theme and responsive helpers
- `lib/domain` — entities, repository contracts, use cases
- `lib/data` — repository implementations and model data
- `lib/presentation` — UI pages and widgets
