# Project Architectural Guidelines

## 1. Project Structure
The `lib/` directory follows this layered structure:
- `lib/blocs/` — State Management BLoC classes (`login_bloc.dart`, `register_bloc.dart`, etc.)
- `lib/constants/` — Constant values (`colors.dart`, `strings.dart`, `dimens.dart`)
- `lib/model/vos/` — Value Objects / DTOs
- `lib/model/models/` — Data Repositories / Domain Models
- `lib/persistence/` — Local Database & Local Storage (DAOs, SharedPrefs, Hive, etc.)
- `lib/network/api/` — API Interfaces & Network Clients
- `lib/network/data_agents/` — Remote Data Agents
- `lib/services/` — Application Services
- `lib/view/pages/` — UI Pages
- `lib/view/widgets/` — Shared Reusable Widgets
- `lib/view/view_items/` — Shared View Component Items

## 2. Constants Folder & Usage (`lib/constants/`)
- All application constants MUST be declared as `const` values inside `lib/constants/`:
  - **`lib/constants/colors.dart`**: Holds color constants (e.g., `kPrimaryColor`, `kBackgroundColor`).
  - **`lib/constants/strings.dart`**: Holds all string constants (e.g., `kAppName`, `kWelcomeBack`, `kSignIn`).
  - **`lib/constants/dimens.dart`**: Holds dimension constants (margins, padding, radiuses, font sizes).
- All string literals, color hexes, and dimensions across the UI must be referenced from these `const` files.

## 3. Page & State Management Pattern (Provider BLoC Pattern)
- **Stateless Pages**: Every page in `lib/view/pages/` must be a `StatelessWidget`.
- **BLoC Location & Naming**: ALL BLoC files MUST be located inside **`lib/blocs/`** directory (e.g., `lib/blocs/login_bloc.dart`). The BLoC extends `ChangeNotifier`.
- **Provider Binding**: The main page wraps its layout using `ChangeNotifierProvider<[Page]Bloc>(create: (_) => [Page]Bloc())`.
- **Single-File Section Views**: Extract page-specific section views (e.g., `TitleView`, `UserInputView`, `ButtonView`) inside the same page file (`[page_name]_page.dart`) to keep the page clean and self-contained without over-fragmentation.
