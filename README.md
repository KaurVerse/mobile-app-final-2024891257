# Global Tadka

A Flutter app for browsing recipes by category, searching meals, reading full
recipes, and saving favorites on the device. Recipe data comes from
[TheMealDB](https://www.themealdb.com/api.php).

## Student information
- **Name:** Jaspreet Kaur
- **Student ID:** 2024891257
- **Course:** Mobile App Design (Flutter), Final Project 2026-2

## Flutter version
Flutter 3.50.1 • channel stable • https://github.com/flutter/flutter.git
(Dart 3.14.0)

## Features
- **Home screen:** all meal categories in a 2-column grid (image and name)
- **Meal list screen:** meals in the chosen category, with thumbnail and name
- **Meal detail screen:** image, name, category, area, ingredients with
  measures, and cooking instructions
- **Search screen:** search meals by name, with a clear "No meals found" message
- **Favorites:** heart icon on the detail screen; favorites are saved with
  `shared_preferences` and are still there after the app is closed and reopened
- **Bottom navigation bar:** Home, Search, Favorites
- **Loading and error states:** loading indicator, readable error message, and
  a Retry button (the app does not crash when offline)
- **About screen:** my name, student ID, and photo
- **Theme:** custom indigo color theme with amber highlights

## Optional extensions implemented
- Random Meal button (floating button on the Home screen)

## Project structure
```
lib/
  main.dart
  models/      category.dart, meal.dart
  services/    meal_api.dart, favorites_storage.dart
  screens/     main_screen.dart, home_screen.dart, meal_list_screen.dart,
               meal_detail_screen.dart, search_screen.dart,
               favorites_screen.dart, about_screen.dart
  widgets/     meal_card.dart, error_view.dart
```

## How to run
1. Clone the repository:
   `git clone https://github.com/KaurVerse/mobile-app-final-2024891257.git`
2. Open the project folder:
   `cd mobile-app-final-2024891257`
3. Install packages:
   `flutter pub get`
4. Start an Android or iOS emulator (it needs internet access)
5. Run the app:
   `flutter run`

## Screenshots
| Home | Meal list | Meal detail |
|------|-----------|-------------|
| ![Home](screenshots/home.png) | ![Meal list](screenshots/list.png) | ![Meal detail](screenshots/detail.png) |

| Search | Favorites | About |
|--------|-----------|-------|
| ![Search](screenshots/search.png) | ![Favorites](screenshots/favorites.png) | ![About](screenshots/about.png) |