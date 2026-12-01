# Savorly — Nepali Recipe Explorer

A Flutter recipe discovery app for **Nepali dishes only**, built for Mobile App Design (2026-2).

## Features
- Browse Nepali food categories: Main Meals, Snacks & Street Food, Breakfast, Soups & Curries, and Sweets & Desserts.
- Explore a curated collection of Nepali recipes such as Dal Bhat Tarkari, Momo, Thukpa, Sel Roti, Chatamari, Aloo Tama, Gundruk ko Jhol, Yomari, Kwati, Dhido, Bara and Chicken Choila.
- View ingredients, measurements and step-by-step cooking instructions.
- Search only the Nepali recipe collection.
- Save and remove favorites; favorites persist after restarting the app using `shared_preferences`.
- Bottom navigation: Home, Search, Favorites.
- Random Nepali recipe button and pull-to-refresh.
- Works offline for recipe browsing because the recipe collection is stored in the app.

## Requirements
- Flutter SDK (Dart 3.4+)
- Android or iOS emulator/device

## Run
1. Extract the project.
2. Open the `recipe_explorer` folder in Visual Studio Code.
3. Open the VS Code terminal.
4. Run:
   ```bash
   flutter pub get
   flutter run
   ```

## Personalize before submission
- Replace `ADD YOUR STUDENT ID` in `lib/screens/about_screen.dart`.
- Replace the placeholder avatar with your own photo if required by your instructor.
- Add at least three screenshots to this README after running the app.

## Project structure
```text
lib/
  main.dart
  models/
    category.dart
    meal.dart
  services/
    meal_api.dart
    favorites_storage.dart
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
    about_screen.dart
  widgets/
    meal_card.dart
```

## Food photographs and credits
Each recipe and category now has a real dish photograph loaded from its original image host. An internet connection is required to display these photos. Photo sources include Wikimedia Commons (Dal Bhat and Bara), Nepal Trekking Experts (Vegetable Momo), Century Spices (Sel Roti), Mountain Rock Treks (Thukpa), TasteAtlas (Chatamari), Wikimedia Commons (Aloo Tama), All Nepal Hiking (Gundruk soup), Honeyguide (Yomari), Republica (Kwati), Himalayan Massif Trek (Dhido), Prem Sekuwa (Chicken Choila), and Nepa Indian Cuisine (Chicken Momo). Please retain these credits and check each source's reuse terms before publishing the app publicly.

## Recipe data note
This version uses a curated local Nepali recipe collection instead of TheMealDB. TheMealDB does not provide a dependable Nepali-only category/filter, so a local collection ensures that every dish shown in the menu, search results, random recipe and favorites is Nepali. Recipe content is intended as a student-project starter and can be expanded or adjusted.

## GitHub submission reminder
Commit regularly (the assignment asks for at least 10 meaningful commits). Include `pubspec.yaml`, `pubspec.lock`, platform folders, and screenshots. Do not commit generated `build/` or `.dart_tool/` folders.
