# recipe_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.



# Recipe Explorer – Flutter Mobile Application

A mobile food recipe application developed for the Mobile App Design final project using Flutter and Dart.

## Project Information

| Item | Details |
|---|---|
| Project Name | Rabin Recipe Explorer |
| Project Type | Mobile Application |
| Framework | Flutter |
| Programming Language | Dart |
| Course | Mobile App Design |
| Semester | 2026-2 |
| API Provider | TheMealDB |


## Application Overview

Recipe Explorer is designed to help users discover, search, and explore different food recipes. Users can browse food categories, view meal information, check ingredients and cooking instructions, and save their favorite recipes for future reference.

The application retrieves recipe information from TheMealDB API and uses local device storage to maintain favorite meals.

## Implemented Features

- **Food Categories:** Display different food categories with images.
- **Meal Browsing:** Explore meals based on selected categories.
- **Recipe Information:** View meal images, category, country, ingredients, quantities, and cooking instructions.
- **Search Functionality:** Search for meals by name.
- **Random Recipe:** Discover a random food recipe.
- **Favorite Management:** Add and remove meals using the favorite button.
- **Local Data Storage:** Save favorite recipes on the device.
- **Bottom Navigation:** Navigate between Home, Search, and Favorites.
- **Pull to Refresh:** Refresh recipe information.
- **Loading and Error Handling:** Display loading indicators, error messages, and retry options.

## Application Architecture

The project follows a structured folder organization to separate data models, API services, application screens, and reusable UI components.

```text
lib/
│
├── main.dart
│
├── models/
│   ├── category.dart
│   └── meal.dart
│
├── services/
│   ├── meal_api.dart
│   └── favorites_storage.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── meal_list_screen.dart
│   ├── meal_detail_screen.dart
│   ├── search_screen.dart
│   └── favorites_screen.dart
│
└── widgets/
    └── meal_card.dart
```

## Development Environment

The following tools and technologies are used in this project:

| Tool / Package | Purpose |
|---|---|
| Flutter SDK | Application framework |
| Dart SDK | Application programming language |
| http | Communicating with the recipe API |
| shared_preferences | Saving favorite meals locally |
| Material Design | Application interface |
| VS Code | Code development and editing |
| Android Studio | Android emulator and SDK |

## API Configuration

**API Name:** TheMealDB

**API Website:** https://www.themealdb.com/api.php

The application communicates with TheMealDB to retrieve food-related information.

Main API operations:

| API Operation | Purpose |
|---|---|
| `categories.php` | Retrieve food categories |
| `filter.php?c=Seafood` | Retrieve meals by category |
| `search.php?s=chicken` | Search meals by name |
| `lookup.php?i=52772` | Retrieve complete meal details |
| `random.php` | Retrieve a random meal |

## Favorite Storage

The application uses the `shared_preferences` package for local data persistence.

Favorite functionality includes:

- Saving selected meals.
- Removing previously saved meals.
- Retrieving saved meals.
- Maintaining favorite information after restarting the application.

Favorite information is stored locally on the user's device.

## Running the Application

### Requirements

- Flutter SDK installed.
- Dart SDK installed.
- Android Studio or VS Code.
- Android emulator or physical device.
- Internet connection for online recipe information.

### 1. Install Dependencies

Open the project directory in the terminal and execute:

```bash
flutter pub get
```

### 2. Check Connected Devices

```bash
flutter devices
```

### 3. Run the Application

```bash
flutter run
```

### 4. Check Code Quality

```bash
flutter analyze
```

### 5. Execute Tests

```bash
flutter test
```

## Testing and Verification

The following manual checks are relevant to the application's main functionality:

- [ ] Home screen displays food categories.
- [ ] Selecting a category displays related meals.
- [ ] Search returns matching meals.
- [ ] Recipe details display ingredients and instructions.
- [ ] Random recipe functionality works.
- [ ] Favorite meals can be added successfully.
- [ ] Favorite meals can be removed successfully.
- [ ] Saved favorites remain available after restarting the application.
- [ ] Loading and error messages display correctly.
- [ ] Retry functionality works after network errors.
- [ ] Navigation between application screens works correctly.

## Application Screenshots

Screenshots of the completed application can be added below.

### Home Screen

![Home Screen](assets/home.png)



### Recipe Details

![Recipe Details](assets/receipe.png)

### Favorites Screen

![Favorites Screen](assets/favorites.png)

## Project Learning Outcomes

During the development of this project, I gained practical experience in:

- Developing mobile applications using Flutter.
- Writing application logic using Dart.
- Connecting applications with REST APIs.
- Retrieving and processing JSON data.
- Implementing navigation between screens.
- Managing application state using Flutter.
- Storing data locally using SharedPreferences.
- Creating reusable widgets and organized project structures.
- Handling loading states and network errors.

## Future Enhancements

Possible improvements for future versions include:

- User login and registration.
- Personal recipe collections.
- Recipe ratings and reviews.
- Advanced meal filtering.
- Improved application animations and UI design.

## Data Source and References

- Flutter Documentation: https://docs.flutter.dev/
- Dart Documentation: https://dart.dev/
- TheMealDB API: https://www.themealdb.com/api.php
- Material Design: https://m3.material.io/


---

*Developed as an academic final project using Flutter and Dart.*