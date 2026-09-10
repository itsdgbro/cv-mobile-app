# Riverpod & Presentation Rules

When building UI and state controllers:

## 1. Controller Patterns
- Use modern Riverpod code-generation with `@riverpod`.
- For asynchronous operations (e.g. data fetching, form submissions), extend `_$YourController` and use `AsyncNotifier<T>` / `FutureOr<T> build()`.
- Use `AsyncValue.loading()`, `AsyncValue.data()`, and `AsyncValue.error()` to represent operation lifecycle.
- Keep business logic in domain use cases; controllers simply invoke use cases and manage UI state transitions.

## 2. Widget Consumption Patterns
- Extend `ConsumerWidget` for stateless widgets and `ConsumerStatefulWidget` only when local UI animation controllers / text controllers require lifecycle management.
- Use `ref.watch(provider)` inside `build()` to react to state changes.
- Use `ref.listen(provider, (previous, next) { ... })` inside `build()` to trigger one-off side effects like showing snackbars, toasts, or navigating on success/error.
- Use `ref.read(provider.notifier)` inside event callbacks (e.g., `onPressed`) to trigger actions.

## 3. UI Rendering & Error States
- Always handle async states gracefully using `.when()` or `.maybeWhen()`:
  ```dart
  final state = ref.watch(productsControllerProvider);
  return state.when(
    data: (products) => ProductListView(products: products),
    loading: () => const AppLoadingIndicator(),
    error: (failure, stack) => AppErrorView(failure: failure),
  );
  ```
