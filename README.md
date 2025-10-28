# Svāda - Authentic Indian Recipes App

A beautiful Flutter app featuring traditional Indian recipes with Firebase Realtime Database integration.

## Features

- 🍽️ **Recipe Collection**: Browse through authentic Indian recipes across different categories
- 🔍 **Search Functionality**: Search recipes by name
- 🏷️ **Category Filters**: Filter recipes by categories (Svādish, Bhaji, Roti, Chawal, Mithai, Others)
- 📱 **Beautiful UI**: Traditional Indian-themed design with saffron, maroon, and cream colors
- 🎯 **Step-by-Step Cooking**: Guided cooking instructions with progress indicators
- 📊 **Recipe Details**: Complete information including ingredients, cooking time, and difficulty
- 🔄 **Firebase Integration**: Real-time data synchronization with Firebase Realtime Database

## Screenshots

### App Flow
1. **Splash Screen**: Beautiful animated splash with app logo
2. **Home Screen**: Grid view of recipes with search and category filters
3. **Recipe Detail Screen**: Complete recipe information with ingredients
4. **Step Screen**: Step-by-step cooking instructions

## Setup Instructions

### 1. Firebase Setup

1. Create a Firebase project at https://console.firebase.google.com
2. Enable Firebase Realtime Database
3. Add your Android configuration:
   - Download `google-services.json`
   - Place it in `android/app/`
4. Configure Firebase for your Flutter app

### 2. Upload Recipe Data

Upload the `recipes.json` file to Firebase Realtime Database:

```bash
# Option 1: Using Firebase Console
# Go to Firebase Console > Realtime Database
# Import recipes.json from the project root

# Option 2: Using Firebase CLI
firebase database:set /recipes recipes.json
```

### 3. Run the App

```bash
# Install dependencies
flutter pub get

# Run on connected device/emulator
flutter run
```

## Project Structure

```
lib/
├── main.dart                  # App entry point
├── models/
│   └── recipe.dart           # Recipe data model
├── providers/
│   └── recipe_provider.dart   # State management
├── screens/
│   ├── splash_screen.dart     # Splash screen
│   ├── home_screen.dart       # Home screen with recipes grid
│   ├── recipe_detail.dart     # Recipe detail view
│   └── step_screen.dart       # Step-by-step cooking
├── services/
│   └── firebase_service.dart  # Firebase integration
├── widgets/
│   ├── category_chip.dart     # Category filter chip
│   ├── recipe_card.dart       # Recipe grid card
│   └── custom_search_bar.dart # Search bar widget
└── constants/
    ├── colors.dart            # App color palette
    └── text_styles.dart       # Text styling

recipes.json                   # Sample recipe data
```

## Color Palette

The app uses a traditional Indian color scheme:

- **Saffron**: #FFB300
- **Deep Orange**: #FF6F00
- **Maroon**: #7B1E3B
- **Green**: #2E7D32
- **Cream Background**: #FFF3E0

## Dependencies

- `flutter`: SDK
- `firebase_core`: Firebase initialization
- `firebase_database`: Realtime Database
- `provider`: State management
- `google_fonts`: Beautiful typography

## Recipe Data Structure

Each recipe in Firebase should follow this structure:

```json
{
  "id": "recipe_id",
  "name": "Recipe Name",
  "category": "Category",
  "image": "https://image-url.com",
  "time": "30 min",
  "difficulty": "Easy",
  "description": "Recipe description",
  "ingredients": ["Ingredient 1", "Ingredient 2"],
  "steps": ["Step 1", "Step 2"]
}
```

## Features in Detail

### Search & Filter
- Search recipes by name in real-time
- Filter by category using horizontal scrolling chips
- Combined search and filter functionality

### Recipe Cards
- Beautiful grid layout (2 columns)
- Recipe images with fallback icons
- Cooking time display
- Smooth animations and transitions

### Recipe Detail
- Full-screen recipe images
- Cooking time and difficulty badges
- Detailed ingredient list with numbered items
- Large "Start Cooking" button

### Step-by-Step
- Individual pages for each cooking step
- Progress indicator showing current step
- Previous/Next navigation
- Visual step numbers
- Gradient backgrounds

## Firebase Configuration

### Security Rules

Set up your Firebase Realtime Database rules:

```json
{
  "rules": {
    "recipes": {
      ".read": true,
      ".write": false
    }
  }
}
```

## Build & Deploy

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

## Future Enhancements

- ⭐ Favorites functionality
- 📸 Recipe photo gallery
- 🔔 Cooking timers
- 📝 Save custom notes
- 🌐 Multiple language support
- 💾 Offline caching

## Contributing

Contributions are welcome! Feel free to submit a Pull Request.

## License

This project is created for educational purposes.

---

**Made with ❤️ for authentic Indian cuisine lovers!**
