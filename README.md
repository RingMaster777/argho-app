# Argho - Flutter Mobile App

A mobile-optimized chemical inventory management system built with Flutter.

## Features

### 📱 Dashboard Screen

- Quick stats overview (Total Chemicals, Low Stock, Monthly Usage)
- Monthly usage bar chart
- Recent chemicals list
- Clean, minimal mobile-first design

### 📦 Inventory Screen

- Full chemical inventory list
- Search functionality
- Filter by status (All, Safe, Low, Critical)
- Tap to view details

### 🔮 Predictions Screen

- AI-powered prediction insights
- Upcoming chemical needs forecast
- Confidence levels for each prediction
- Visual progress indicators

### 📊 Chemical Detail Screen

- Detailed chemical information
- Stock level visualization
- Purchase and usage statistics
- Quick action buttons (Restock, View History)

## Design Highlights

- **Mobile-First**: Optimized for smartphone screens
- **Clean UI**: Light theme with soft colors (blue, green, amber, red)
- **Card-Based Layout**: Modern card design with rounded corners and subtle shadows
- **Bottom Navigation**: Easy thumb-friendly navigation
- **Material Design 3**: Following latest Flutter design guidelines

## 🚀 Automatic Builds with GitHub Actions (FREE)

GitHub Actions automatically builds Android APK and iOS IPA when you push code.

### Setup Instructions:

1. **Create a GitHub account** (free): https://github.com/signup
2. **Create a new repository**:
   - Click "New" on GitHub
   - Name it `argho` (or any name)
   - Choose **Public** (important for free builds)
   - Click "Create repository"

3. **Push your project to GitHub**:

   ```bash
   cd "c:\Users\Rashik Mahmud\Desktop\chemical inventory\flutter"

   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/argho.git
   git push -u origin main
   ```

4. **GitHub Actions will automatically start building!**
   - Go to your repository → "Actions" tab
   - Watch the build progress
   - Wait for both Android and iOS builds to complete

5. **Download your builds**:
   - Click the completed workflow
   - Scroll down to "Artifacts"
   - Download `argho-apk` (Android)
   - Download `argho-ipa` (iOS)

### What's Included:

- ✅ Automatic Android APK build
- ✅ Automatic iOS IPA build
- ✅ Code analysis & testing
- ✅ Completely free

---

## Installation (Local Development)

1. Install Flutter SDK (3.22.0 or higher)
2. Navigate to the flutter directory:
   ```bash
   cd flutter
   ```
3. Get dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## Dependencies

- **fl_chart**: ^0.68.0 - For beautiful charts and graphs
- **Flutter Material 3**: Modern UI components

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── chemical.dart           # Data models
├── data/
│   └── mock_data.dart          # Mock chemical data
├── screens/
│   ├── dashboard_screen.dart   # Main dashboard
│   ├── inventory_screen.dart   # Inventory list
│   ├── predictions_screen.dart # AI predictions
│   └── chemical_detail_screen.dart # Detail view
├── widgets/
│   ├── stat_card.dart          # Reusable stat card
│   └── chemical_card.dart      # Chemical list item
└── theme/
    └── app_theme.dart          # App theme & colors
```

## Data

The app currently uses mock data to demonstrate functionality. In production, you would connect this to a backend API or local database like:

- Firebase
- SQLite
- REST API
- GraphQL

## Customization

### Colors

Edit `lib/theme/app_theme.dart` to customize the color scheme.

### Mock Data

Update `lib/data/mock_data.dart` to change the sample chemicals and predictions.

## Screenshots

The app features:

- Bottom navigation with 3 main sections
- Professional dashboard with charts
- Filterable inventory list
- Detailed chemical view with statistics
- AI prediction cards with confidence scores

## Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web (with responsive design)

## Future Enhancements

- [ ] Add real database integration
- [ ] Implement user authentication
- [ ] Add barcode scanning for chemicals
- [ ] Export reports to PDF
- [ ] Push notifications for low stock
- [ ] Dark mode support
- [ ] Multi-language support

## License

This is a demo project for educational purposes.
