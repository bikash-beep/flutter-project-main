# Bikash Kitchen (Recipe Explorer)

A Flutter recipe application that allows users to browse meals by category, search for recipes, view complete cooking instructions, and save their favorite meals locally.

Recipe data is provided by [TheMealDB](https://www.themealdb.com/api.php).

## Student Information

- **Name:** Bohora Bikesh
- **Student ID:** 2024591034
- **App Name:** Bikash Kitchen
- **Framework:** Flutter
- **Language:** Dart
- **API:** TheMealDB

## Features

- Home screen displaying recipe categories in a grid.
- Browse meals by category.
- View complete meal details, including images and ingredients.
- Display ingredient measurements and cooking instructions.
- Search recipes by meal name.
- Display a message when no search results are found.
- Save and remove favorite recipes.
- Store favorites locally using `shared_preferences`.
- Keep favorites saved after restarting the application.
- Bottom navigation with Home, Search, and Favorites.
- Loading indicators and error messages.
- Retry option when loading data fails.
- About dialog displaying student information.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- Shared Preferences
- Material Design 3

## Screenshots

Add your application screenshots inside a folder named `screenshots`.

| Meal Details | Favorites |
|---|---|
| ![Meal Details](screenshots/detail.png) | ![Favorites](screenshots/favorites.png) |

![Home Screen](screenshots/home.png)

## How to Run

Make sure Flutter is installed and an Android emulator or physical device is connected.

```bash
git clone https://github.com/bikash-beep/flutter-project-main.git
cd flutter-project-main
flutter pub get
flutter run
```

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── category.dart
│   └── meal.dart
├── services/
│   ├── meal_api.dart
│   └── favorites_storage.dart
├── screens/
│   ├── home_screen.dart
│   ├── meal_list_screen.dart
│   ├── meal_detail_screen.dart
│   ├── search_screen.dart
│   └── favorites_screen.dart
└── widgets/
    ├── about_dialog.dart
    ├── meal_card.dart
    ├── net_image.dart
    └── state_views.dart

assets/
├── branding/
└── images/
```

## Developer

**Bohora Bikash**

Student ID: 2024591034

**Bikash Kitchen – Recipe Explorer**
