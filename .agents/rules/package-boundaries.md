# Standalone Architecture & Core UI Rules

Each application (`sastobite_customer` and `sastobite_vendor`) maintains its own self-contained core UI and theme under `lib/core/`:

## 1. Core Layer Responsibilities (`lib/core/`)
- **Design Tokens**: Color schemes (`app_colors.dart`), spacing/radius (`app_sizes.dart`), and typography (`app_typography.dart`).
- **Themes**: Material 3 base theme (`app_theme.dart`) and app-specific theme (`customer_theme.dart` / `vendor_theme.dart`).
- **Reusable UI Components**: Standardized buttons (`sasto_button.dart`), input fields, dialogs, and cards in `lib/core/components/`.

## 2. Feature Boundaries
- Feature-specific business logic, entities, repositories, and UI widgets belong inside `lib/features/<feature>/` adhering to Feature-First Clean Architecture.
- Do not mix vendor feature code into `sastobite_customer`, and vice versa.
