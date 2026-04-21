# FinCoach — Financial Behaviour Coach

A Flutter app helping young adults build smart money habits through behavioural insights, gamified challenges, and personalised financial coaching.

## Project Structure

```
fincoach/
├── lib/
│   ├── main.dart                          # App entry point, bottom nav shell
│   ├── theme/
│   │   └── app_theme.dart                 # Colors, typography, ThemeData
│   ├── models/
│   │   ├── quiz_question.dart             # Quiz Q&A data + constants
│   │   ├── personality_result.dart        # Personality types + fromAnswers logic
│   │   └── dashboard_data.dart            # Mock data: spending, goals, challenges
│   ├── widgets/
│   │   └── app_card.dart                  # Reusable AppCard, SectionLabel, TagPill
│   └── screens/
│       ├── quiz/
│       │   ├── quiz_screen.dart           # 5-question interactive quiz
│       │   └── quiz_result_screen.dart    # Animated personality result
│       └── dashboard/
│           └── dashboard_screen.dart      # Full dashboard with charts & cards
├── assets/images/
├── pubspec.yaml
└── README.md
```

## Screens Built

### Screen 1 — Money Personality Quiz
- 5 behavioural questions with emoji option tiles
- Animated progress bar and slide transitions between questions
- Derives personality type from answer patterns
- 4 personality types: Strategic Thinker, Spontaneous Spender, Cautious Saver, Mindful Learner

### Screen 2 — Dashboard
- Greeting header with health score cards (2x2 grid)
- AI Insight strip highlighting spending patterns
- Animated spending breakdown bars per category
- Weekly bar chart (fl_chart)
- Goal progress indicators with animation
- Gamified challenges with XP badges and progress bars
- Weekly check-in streak dots

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run on device/emulator
flutter run

# Build APK
flutter build apk --release

# Build iOS
flutter build ios --release
```

## Dependencies

| Package              | Purpose                          |
|----------------------|----------------------------------|
| google_fonts         | Syne (headings) + DM Sans (body) |
| fl_chart             | Weekly spending bar chart        |
| percent_indicator    | Circular progress widgets        |
| shared_preferences   | Persist quiz results locally     |
| intl                 | Currency formatting              |

## State Management
Uses `setState` for simplicity — suitable for this scope. Can be migrated to Riverpod or Bloc as the project scales.

## Next Screens to Build
- Goal Planning screen
- Spending Insights / AI Analysis deep-dive
- Profile & Settings
- Onboarding flow
