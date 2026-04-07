# MVVM Structure Guide

Use this structure for all future projects and features.

## Target `lib` structure

```text
lib/
  app/
    app.dart
    bootstrap.dart
    router/
      app_router.dart
    di/
      locator.dart
    providers/
      app_providers.dart
  core/
    constants/
    error/
    localization/
    local_storage/
    network/
    theme/
    utils/
  shared/
    widgets/
    responsive/
  features/
    <feature_name>/
      data/
        datasources/
        models/
        repositories/
      domain/
        entities/
        repositories/
        usecases/
      presentation/
        view/
        viewmodel/
        widgets/
```

## Layer Rules

- `presentation` contains UI and `ViewModel` only.
- `domain` contains business rules, entities, repository contracts, use cases.
- `data` contains API/local implementations and models.
- `core` is app-wide shared system code.
- `shared` is reusable UI/responsive components across features.

## Rename/Move Plan for your current code

- Move `Responsive/` to `shared/responsive/` (lowercase names).
- Move `widgets/` to `shared/widgets/`.
- Move `core/Storage/new_storage/` to `core/local_storage/`.
- Move `app/locator.dart` to `app/di/locator.dart`.
- Move `app/all_provider.dart` to `app/providers/app_providers.dart`.

## Naming conventions

- Folders: `snake_case`
- Files: `snake_case.dart`
- Classes: `PascalCase`
- Feature folders: singular and clear (`auth`, `profile`, `orders`)

## How to add a new feature

1. Create `features/<feature_name>/data/domain/presentation`.
2. Add repository interface in `domain/repositories`.
3. Add use case in `domain/usecases`.
4. Add implementation in `data/repositories`.
5. Add UI + viewmodel in `presentation`.
6. Register dependencies in `app/di/locator.dart`.
