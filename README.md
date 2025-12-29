# Card Carousel through API Data Fetching

A Flutter application demonstrating a smooth vertical swipeable carousel with no frame drops, using Clean Architecture and Bloc state management.

## Features

- **Vertical Swipeable Carousel**: Custom stack-based implementation for smooth animations.
- **Dynamic Data**: Fetches data from a mock API.
- **State Handling**: Handles <= 2 items and > 2 items gracefully.
- **Flipping Tags**: Cards feature a flipping tag animation if configured.
- **Clean Architecture**: Separated into Data, Domain, and Presentation layers.

## Architecture

The project follows **Clean Architecture** principles:

- **Domain Layer**: Entities, UseCases, Repository Interfaces. (Pure Dart, no Flutter dependencies).
- **Data Layer**: Models, RemoteDataSource, Repository Implementation.
- **Presentation Layer**: Bloc, Pages, Widgets.

### State Management
- **Bloc**: Used for managing the state of the carousel (Loading, Loaded, Error).

## Tech Stack

- Flutter & Dart
- `flutter_bloc`
- `http`
- `equatable`
- `get_it` (Dependency Injection)
- `cached_network_image`
- `google_fonts`

## Setup & Run

1.  **Clone the repository**.
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run the app**:
    ```bash
    flutter run
    ```

### Troubleshooting (Web)

If you see **"Failed to load cards"** when running on Chrome, it is likely a **CORS (Cross-Origin Resource Sharing)** issue because the mock API does not allow access from `localhost`.

To fix this, run Chrome with web security disabled:

```bash
flutter run -d chrome --web-browser-flag "--disable-web-security"
```

## Testing

Run unit and widget tests:

```bash
flutter test
```

### Test Coverage
- **Unit Tests**: `CarouselBloc` logic, Repository implementation.
- **Widget Tests**: `CarouselWidget` rendering and interaction.

## Assumptions & Decisions

- **API**: The app currently fetches from Mock 2 (9 items) to demonstrate the complex case. Logic to switch mocks can be easily added.
- **Carousel Logic**:
    - **Swipe Up**: The second card slides UP to cover the top card (which scales down slightly). This creates a "stacking" effect where the top card is pushed to the back.
    - **Stack Effect**: Hidden cards emerge from behind the second card as it moves up, maintaining a continuous flow.
- **Frame Drops**:
    - Used `Transform` and `Opacity` widgets which are optimized for animations.
    - Avoided heavy computations in the `build` method.
    - Used `CachedNetworkImage` for efficient image loading.

## Frame Drop Prevention
To ensure 60fps:
- Used `AnimatedBuilder` / `AnimationController` for smooth transitions.
- Minimized widget rebuilds by splitting components (`CardWidget`, `FlippingTag`).
- Used `const` constructors where possible.
