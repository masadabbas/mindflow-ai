# MindFlow AI

**Think Once. Let AI Organize Everything.**

An offline-first AI productivity mobile application built with Flutter.

## Architecture

This project follows **Clean Architecture** with feature-first organization.

### Folder Structure

```
lib/
├── core/
│   ├── config/          # App configuration
│   ├── constants/       # App constants, strings, asset paths
│   ├── theme/           # Theme system (colors, typography, spacing)
│   ├── router/          # GoRouter navigation setup
│   ├── services/        # Service layer (future: DB, AI, etc.)
│   ├── utils/           # Extensions, responsive helpers
│   └── widgets/         # Reusable UI components
├── features/
│   ├── home/            # Home screen (Module 1)
│   ├── tasks/           # Tasks placeholder
│   ├── record/          # Record placeholder
│   ├── calendar/        # Calendar placeholder
│   ├── settings/        # Settings UI
│   └── shared/          # Shared feature widgets
└── main.dart            # Entry point
```

### Tech Stack

| Component | Package |
|-----------|---------|
| State Management | Riverpod |
| Routing | GoRouter |
| Theming | Flex Color Scheme |
| Typography | Google Fonts |
| Animations | Flutter Animate |
| Responsive | Responsive Framework |
| Utilities | Intl, Equatable |

### Theme System

- Material 3 with Dynamic Color support
- Light and Dark themes
- Google Fonts (Inter for body, Poppins for headings)
- Consistent spacing, radius, and elevation tokens
- Smooth animations with Flutter Animate

### Design Principles

1. **SOLID** - Single responsibility, interface segregation
2. **DRY** - Reusable widgets and constants
3. **Offline-first** - Architecture designed for local-first
4. **Performance** - Minimal rebuilds, efficient widgets
5. **Accessibility** - Material 3, proper contrast, adaptive layouts

### Module 1

The first module establishes the project foundation:
- Complete project structure with Clean Architecture
- Production-ready theme system with light/dark mode
- Navigation with GoRouter and bottom navigation
- Home screen with greeting, search bar, overview stats, and quick action cards
- Settings screen with theme mode toggle and about section
- Placeholder screens for upcoming features
- Reusable widget library
- Responsive design (phones + tablets)
- Smooth animations

## Getting Started

### Prerequisites

- Flutter SDK ^3.2.0
- Dart SDK ^3.2.0

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd mindflow_ai

# Get dependencies
flutter pub get

# Run the app
flutter run
```

### Build

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release
```

## Project Status

- [x] Module 1: Project Foundation & Home UI
- [ ] Module 2: Voice Recording
- [ ] Module 3: Speech Recognition
- [ ] Module 4: AI Integration
- [ ] Module 5: Task Management
- [ ] Module 6: Calendar Integration
- [ ] Module 7: Database & Search
