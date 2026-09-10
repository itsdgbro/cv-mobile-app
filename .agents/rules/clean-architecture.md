# Clean Architecture Rules for SastoBite Apps

When creating or modifying files in `apps/customer/lib/features/` or `apps/vendor/lib/features/`:

> **Primary Reference**: Always adhere to [`docs/architecture.md`](../../docs/architecture.md) and [`docs/business-rules.md`](../../docs/business-rules.md).

## 1. Domain Layer (`features/<feature>/domain/`)
- **Pure Dart Only**: NEVER import `package:flutter/material.dart`, `package:flutter/widgets.dart`, or any UI package.
- **Entities**: Define immutable domain entities using `@freezed` with zero JSON serialization logic.
- **Repository Interfaces**: Define abstract repository contracts. All methods must return `Future<Either<Failure, T>>` or `Stream<Either<Failure, T>>` using `fpdart`.
- **Use Cases**: Encapsulate a single business operation per usecase (e.g., `GetProductsUseCase`, `LoginWithEmailUseCase`).

## 2. Data Layer (`features/<feature>/data/`)
- **Models / DTOs**: Use `@freezed` + `@JsonSerializable` for API payloads. Provide mapping methods: `toEntity()` and `fromEntity()`.
- **Data Sources**: Throw typed exceptions (`ServerException`, `CacheException`, `UnauthorizedException`). Never return `Either` directly from data sources.
- **Repositories**: Catch all exceptions thrown by data sources and map them to domain `Failure` instances returned in `Left(Failure)`.

## 3. Presentation Layer (`features/<feature>/presentation/`)
- **Controllers**: Use `@riverpod` annotated `AsyncNotifier` or `Notifier`.
- **Views**: Consume Riverpod providers using `ConsumerWidget` or `ConsumerStatefulWidget`. Never make direct network calls or access data sources from views.
- **Design System Usage**: Use UI tokens, typography, and widgets exported by `package:sastobite/sastobite.dart`.
