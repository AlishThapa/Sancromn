# Project Rules and Architecture

## Folder Architecture

The project follows a strict feature-based architecture within the `lib` directory:

- `lib/`
  - `features/`: Contains all feature-specific logic and UI.
  - `utils/`: Shared utilities, constants, and helpers.
  - `services/`: External service integrations (API, Local Storage, etc.).
  - `core/`: Core components like themes, routing, and shared models.

### Feature Structure

Each feature folder (e.g., `dashboard`) should be organized as follows:

- `features/dashboard/`
  - `dashboard_page.dart`: The main screen entry point. It should only contain high-level layout and components.
  - `riverpod/`: Riverpod providers, notifiers, and states for the feature.
  - `widgets/`: Small, reusable components or specific sections (e.g., `MetricCard`).
  - `models/`: Immutable data models (using Freezed).

## Development Rules

1.  **Strict Clean Architecture**: Maintain clear separation between UI, business logic, and data services.
2.  **No `setState`**: The use of `setState` is strictly prohibited. Use **Riverpod** for all state management.
3.  **High-Frequency Data Handling**:
    - All heavy processing (JSON parsing, byte stream handling) must happen in a **Background Isolate**.
    - Use **`TransferableTypedData`** for zero-copy memory optimization across isolates.
    - Implement **Frame Budgeting** in Notifiers using `SchedulerBinding.instance.addPostFrameCallback` to batch updates and prevent UI choking.
4.  **Component-Based UI**:
    - Feature pages should only compose widgets.
    - Use `ref.watch(provider.select(...))` in leaf-node widgets to ensure granular rebuilds and maintain 60/120 FPS.
5.  **Immutability**: Use `freezed` for all state and data models to ensure structured state diffing.

## Troubleshooting & Code Generation

### "Missing concrete implementations" Error
If you see errors like `Missing concrete implementations of '_$ClassName.toJson'` or similar getter errors, follow these steps:

1.  **Use `abstract class`**: Ensure your Freezed model is declared as an `abstract class`.
    ```dart
    @freezed
    abstract class MyModel with _$MyModel { ... }
    ```
2.  **Regenerate Code**: Run the following command in the terminal to sync the generated files:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
3.  **Analyzer Sync**: If the error persists in the IDE after building, try "Restart Analysis Server" or save the file to trigger a re-scan.
