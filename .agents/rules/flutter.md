# Flutter Standalone Project Rules

## Mandatory Documentation References
Before writing or modifying features, always consult the primary project documentation:
- **Project Overview & Roadmap**: [`docs/project-overview.md`](../../docs/project-overview.md)
- **Frontend Architecture Standard**: [`docs/architecture.md`](../../docs/architecture.md)
- **Core Business Rules & Constraints**: [`docs/business-rules.md`](../../docs/business-rules.md)
- **Phase Scope & Acceptance**: [`docs/phases/phase-1/`](../../docs/phases/phase-1/)

## Engineering Standards
- Use `fvm flutter` for all flutter commands to adhere to pinned SDK `3.47.2`.
- Enforce strict typing, avoid untyped dynamic values, and eliminate all linter warnings before finalizing changes.
- In domain layers, keep entities pure Dart without importing `flutter/material.dart`.
- In presentation layers, construct controllers using `@riverpod` annotations and keep UI logic declarative with `AsyncValue`.
- Manage dependencies and run tests independently within each project directory (`sastobite_customer` or `sastobite_vendor`).
