# FirstSpark

**"A Small Spark of Knowledge, A Big Step Towards Safety."**

FirstSpark is an offline-first Android public safety and first-aid assistance mobile application built with Flutter and Material 3. It provides calm, step-by-step guidance, safety warnings, and quick emergency call confirmation (`112`) for bystanders during common injuries and urgent situations.

## Key Features

- **Animated Splash & Onboarding**: Introduces FirstSpark's purpose, step-by-step guidance, and emergency calling flow.
- **Home Dashboard**: Welcome header with offline status badge, search bar, India `112` emergency banner, recently viewed guides, popular guides carousel, 2-column injury category grid, and safety reminders.
- **8 Offline Injury Categories**:
  - Cuts and Wounds
  - Burns and Scalds
  - Nosebleeds
  - Sprains
  - Falls and Minor Injuries
  - Choking
  - Allergic Reactions
  - Fractures
- **Interactive Step-by-Step Instructions**: Injury overview, warning signs, immediate actions, numbered steps with `Previous` / `Next Step` navigation and progress indicator, safety precautions, actions to avoid, medical attention signs, and emergency help prompt.
- **Emergency Assistance (`112`)**: High-visibility `112` call button, location & condition sharing checklist, helpline directory (`112`, `108`, `100`, `101`), and mandatory confirmation dialog before opening the phone dialer.
- **Warnings & Safety Reference**: Filterable guide covering immediate `112` red flags, common first-aid mistakes, and unsafe actions to avoid.
- **Instant Offline Search**: Search across injury titles, symptoms, keywords, steps, and safety warnings.
- **Settings & Accessibility**: Persisted Dark Mode, adjustable Text Size (`85%–140%`), About dialog, Privacy Information, Onboarding replay, and App Version (`1.0.0 (Build 1)`).

## Tech Stack

- **Framework**: Flutter (Material 3) & Dart
- **Local Storage**: `shared_preferences`
- **Phone Dialer Integration**: `url_launcher`

## Getting Started

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

> **Medical Disclaimer**: FirstSpark provides general first-aid guidance for educational and emergency-support purposes only and does not replace professional medical training, diagnosis, or emergency medical care. In any life-threatening emergency, call `112` immediately.
