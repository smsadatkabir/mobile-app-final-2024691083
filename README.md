# TasteTrail – Recipe Explorer App

## Student Information

- **Name:** KABIR S M SADAT
- **Student ID:** 2024691083
- **Course:** Mobile App Design (Flutter)
- **Semester:** 2026-2

## About the Project

TasteTrail is a Flutter-based Recipe Explorer application that helps users discover meals and explore recipes. Users can browse food categories, search for meals, view detailed cooking instructions, and save their favorite recipes.

The application uses **TheMealDB API** to retrieve meal categories and recipe information.

## Technologies Used

- **Flutter:** 3.47.3
- **Dart:** 3.13.3
- **API:** TheMealDB API
- **HTTP:** For API requests
- **Shared Preferences:** For saving favorite meals locally
- **Material Design 3:** For the user interface

## Features

### 1. Home Screen
- Displays food categories.
- Shows category images and names.
- Provides a search bar to find recipes.
- Allows users to open a category and explore its meals.

### 2. Meal List Screen
- Displays meals from the selected category.
- Shows meal images and names.
- Allows users to select a meal to view its details.

### 3. Meal Details Screen
- Displays the meal image and name.
- Shows the meal category and country/area.
- Displays ingredients and their measurements.
- Provides cooking instructions.
- Allows users to add or remove meals from Favorites using a heart button.

### 4. Search Screen
- Allows users to search for meals by name.
- Displays matching search results.
- Shows a message when no matching meals are found.

### 5. Favorites Screen
- Displays saved favorite meals.
- Allows users to open saved meal details.
- Allows users to remove meals from Favorites.
- Stores favorites locally using SharedPreferences.

### 6. Bottom Navigation
- Home
- Search
- Favorites

### 7. About Screen
- Displays the developer's name.
- Displays the student ID.
- Shows the developer's profile photo.
- Provides information about the TasteTrail application.

## Screenshots

### 1. Home Screen

Displays food categories and the recipe search bar.

![TasteTrail Home Screen](screenshots/home.png)

### 2. Search Screen

Allows users to search for recipes by meal name.

![TasteTrail Search Screen](screenshots/search.png)

### 3. About Screen

Displays developer information, profile photo, and student ID.

![TasteTrail About Screen](screenshots/about.png)

## Project Structure

```text
taste_trail/
│
├── assets/
│   └── images/
│
├── screenshots/
│   ├── home.png
│   ├── search.png
│   └── about.png
│
├── lib/
│   ├── models/
│   │   ├── category.dart
│   │   └── meal.dart
│   │
│   ├── services/
│   │   ├── meal_api.dart
│   │   └── favorites_service.dart
│   │
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── meal_list_screen.dart
│   │   ├── meal_details_screen.dart
│   │   ├── search_screen.dart
│   │   ├── favorites_screen.dart
│   │   └── about_screen.dart
│   │
│   └── main.dart
│
├── android/
├── ios/
├── test/
├── pubspec.yaml
├── pubspec.lock
├── README.md
└── .gitignore
```

## API Information

TasteTrail uses TheMealDB API to retrieve recipe information.

API website: https://www.themealdb.com/api.php

The application uses API endpoints for:

- Retrieving meal categories.
- Finding meals by category.
- Searching meals by name.
- Retrieving detailed meal information.

## Installation and Setup

Follow these steps to run the project on your computer.

### 1. Clone the Repository

```bash
git clone https://github.com/smsadatkabir/taste_trail.git
```

### 2. Open the Project Folder

```bash
cd taste_trail
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the Application

```bash
flutter run
```

**Note:** Make sure Flutter is installed and an Android or iOS emulator is running, or a supported device is connected.

## Developer

**KABIR S M SADAT**

Student ID: **2024691083**

Developed as a Mobile App Design (Flutter) final project.

---