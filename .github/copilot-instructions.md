# Copilot / Agent Instructions — Budget Tracker (concise)

Purpose: quick, actionable guidance for an AI coding agent working in this Flutter repo.

Big picture
- Flutter mobile app. Primary Flutter entry: `lib/main.dart`.
- Local persistence: Hive box named `transactions` (see `lib/services/hive_service.dart`).
- Optional cloud sync: Firestore via `lib/services/firebase_service.dart` -> stores under `users/{uid}/transactions/{id}`.

Key model
- `lib/models/transaction_model.dart` is canonical. Map shape keys: `id`, `title`, `amount`, `date` (ISO), `category`, `isIncome`, `recurring`.

Where to look first
- `lib/main.dart`, `lib/screens/home_screen.dart`, `lib/screens/add_expense_screen.dart`.
- Services: `lib/services/hive_service.dart`, `lib/services/firebase_service.dart`, `lib/services/notification_service.dart`.

Important patterns (do not change lightly)
- Singleton/factory services (e.g., `HiveService`, `NotificationService`) — follow same pattern when adding services.
- Hive contract: code stores `TransactionModel.toMap()` in `Hive.box('transactions')` and reads via `TransactionModel.fromMap()`; keep both in sync.
- UI expectations: some UIs call synchronous getters (e.g., `ExpenseService.instance.getExpenses()`) and expect immediate in-memory lists — preserve sync/async semantics.

Developer workflows
- Install deps: `flutter pub get`.
- Run: `flutter run -d <device>` (entry: `lib/main.dart`).
- Tests: `flutter test` (see `test/widget_test.dart`).

Repo-specific TODOs / incomplete files
- `lib/models/expense.dart` and `lib/services/expense_service.dart` are placeholders — `home_screen.dart` depends on them. Prefer implementing `Expense` to mirror `TransactionModel` or refactor `home_screen.dart` to use `TransactionModel`.

Checklist when editing data/storage
- Update `toMap()` and `fromMap()` together.
- Search for `Hive.box('transactions')` and `TransactionModel.fromMap` when changing map shape.
- Preserve Firestore path `users/{uid}/transactions/{id}` if using cloud sync.

Quick examples
- Save locally: `HiveService.add(t)` stores `t.toMap()` at key `t.id`.
- Upload cloud: `FirebaseService.uploadTransaction(t)` writes to `users/{uid}/transactions/{t.id}`.

If you want changes
- Tell me which sections to expand (examples, missing init, or `ExpenseService` implementation) and I will update accordingly.
