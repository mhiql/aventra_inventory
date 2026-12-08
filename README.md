# Aventra Inventory Management App

A Flutter-based inventory management application developed as part of the Aventra Junior Flutter Developer technical assessment.

## Features

- Display inventory products with name, price and stock quantity.
- Search products by name (case-insensitive).
- Filter products to show only in-stock items.
- Display stock availability status.
- Highlight out-of-stock products in red.
- Loading indicator while retrieving products.
- Empty state when no products match the search or filter.
- Error handling with retry functionality.
- Simulated loading delay and controlled error simulation.

## Technology Stack

- **Framework:** Flutter
- **Language:** Dart
- **State Management:** BLoC
- **Architecture:** Clean Architecture
- **Dependency Injection:** GetIt
- **Testing:** Flutter Test
- **Equality:** Equatable

## Project Structure

```text
lib/
├── core/
├── data/
│   ├── datasources/
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── bloc/
│   ├── pages/
│   └── widgets/
├── injection_container.dart
└── main.dart

test/
├── widget_test.dart
└── presentation/
    └── bloc/
        └── inventory_bloc_test.dart
```

## Architecture

The application follows Clean Architecture with three main layers:

### 1. Presentation Layer
- Displays the inventory interface.
- Uses BLoC to manage application state.
- Handles user interactions such as searching and filtering.
- Contains reusable UI components.

### 2. Domain Layer
- Contains the Product entity.
- Defines the ProductRepository abstraction.
- Contains use cases for retrieving products and controlling simulated loading failures.

### 3. Data Layer
- Provides sample inventory data.
- Converts product data into typed models.
- Implements the product repository.

GetIt is used for dependency injection to keep dependencies separate from the UI and business logic.

## Sample Inventory Data

| Product | Price (MYR) | Stock |
|---|---:|---:|
| Laptop | RM 2,500.00 | 5 |
| Mouse | RM 50.00 | 0 |
| Keyboard | RM 120.00 | 8 |
| Monitor | RM 799.00 | 3 |
| USB Cable | RM 20.00 | 0 |
| Webcam | RM 150.00 | 4 |

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Visual Studio Code or Android Studio

### Installation

1. Clone the repository:

```bash
git clone <YOUR_GITHUB_REPOSITORY_URL>
```

2. Navigate into the project:

```bash
cd aventra_inventory
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

To run in Chrome:

```bash
flutter run -d chrome
```

## Testing

Run static analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

The automated tests cover:
- Application loading.
- Successful inventory retrieval.
- Case-insensitive product search.
- In-stock filtering.
- Empty search results.

## Error Simulation

The application includes a **Test Error** button to simulate a failed inventory request.

When triggered:
1. The application displays an error state.
2. The user can select Retry.
3. The application attempts to load the inventory again.

## Developer

Developed by **Muhammad Haiqal Bin Norhadzrami** as part of the Aventra Junior Flutter Developer technical assessment.
