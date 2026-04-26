# Stock Trading App - Watchlist UI with BLoC Architecture

A Flutter application that replicates a stock trading app watchlist UI and functionality using the BLoC (Business Logic Component) architecture pattern. The app is styled similar to modern trading apps like Zerodha with a clean, responsive design.

## Features

### 🎯 Watchlist Screen
- **Market Summary Row**: Displays SENSEX and NIFTY BANK with current values and changes (green for gains, red for losses)
- **Search Bar**: Real-time search functionality to filter stocks by name or type
- **Tabbed Interface**: Multiple watchlist tabs (Watchlist 1, Watchlist 5, Watchlist 6)
- **Sort Button**: Ready for sort functionality implementation
- **Stock List**: Clean, scrollable list of stocks with:
  - Stock name and type (NSE | EQ, IDX, OPT, etc.)
  - Current price (right-aligned)
  - Price change with color indicators
- **Bottom Navigation Bar**: Five navigation tabs (Watchlist, Orders, GTT, Portfolio, Funds)
- **Edit Watchlist Access**: Quick access to edit watchlist via AppBar button

### ✏️ Edit Watchlist Screen
- **Editable Watchlist Name**: Click the edit icon to rename the watchlist
- **Drag-and-Drop Reordering**: ReorderableListView for smooth stock reordering
  - Drag handle icon on the left
  - Delete icon on the right for quick stock removal
- **Bottom Action Buttons**:
  - "Edit other watchlists" - Navigate to manage other watchlists
  - "Save Watchlist" - Primary CTA to save changes

### 🏗️ Architecture - BLoC Pattern

The application follows clean architecture principles with BLoC for state management:

```
lib/
├── main.dart                           # App entry point
├── models/
│   ├── stock.dart                      # Stock data model
│   └── models.dart                     # Barrel export file
├── features/
│   └── watchlist/
│       ├── bloc/
│       │   ├── watchlist_bloc.dart     # BLoC class with business logic
│       │   ├── watchlist_event.dart    # Events (LoadWatchlist, Reorder, Delete, etc.)
│       │   ├── watchlist_state.dart    # States (Initial, Loading, Loaded, Error)
│       │   └── bloc.dart               # Barrel export file
│       ├── screens/
│       │   ├── watchlist_screen.dart   # Main watchlist UI
│       │   └── edit_watchlist_screen.dart  # Edit watchlist with drag-drop
│       └── widgets/
│           ├── market_summary_row.dart # Market summary component
│           ├── search_bar_widget.dart  # Search functionality
│           ├── stock_tile.dart         # Individual stock display
│           ├── draggable_stock_tile.dart # Draggable stock item
│           └── widgets.dart            # Barrel export file
```

## BLoC Implementation Details

### Events
- `LoadWatchlistEvent`: Fetches initial watchlist data
- `ReorderWatchlistEvent(oldIndex, newIndex)`: Handles drag-and-drop reordering with proper index shifting
- `DeleteStockEvent(index)`: Removes a stock from the watchlist
- `UpdateWatchlistNameEvent(newName)`: Updates the watchlist name

### States
- `WatchlistInitialState`: Initial state before loading
- `WatchlistLoadingState`: Loading state with spinner
- `WatchlistLoadedState`: Contains list of stocks and watchlist name with `copyWith` method
- `WatchlistErrorState`: Error state with error message

### Key Features
- **Immutable States**: All states are immutable using `const` constructors and `Equatable`
- **copyWith Implementation**: Allows safe state updates without recreating entire state
- **Proper Index Handling**: Reorder logic correctly handles index shifting for drag-and-drop

## Data Model

### Stock
```dart
class Stock {
  final String name;      // e.g., "RELIANCE", "HDFCBANK"
  final String type;      // e.g., "NSE | EQ", "IDX", "OPT"
  final double price;     // Current price
  final double change;    // Price change (positive or negative)
}
```

## Design System

### Colors
- **Green**: #00C853 (Positive/Gain indicator)
- **Red**: #D50000 (Negative/Loss indicator)
- **Text**: Colors.black87 (Primary), Colors.grey[600] (Secondary)
- **Background**: Colors.white with subtle grey dividers

### Typography
- **Watchlist Title**: Bold, 18px
- **Stock Name**: Semibold, 14px
- **Stock Type**: Regular, 12px (grey)
- **Price**: Semibold, 14px
- **Change**: Semibold, 12px (green/red)

## Sample Data

The app initializes with realistic stock data:
- RELIANCE (NSE | EQ)
- HDFCBANK (NSE | EQ)
- ASIANPAINT (NSE | EQ)
- NIFTY IT (IDX)
- RELIANCE SEP 1880 CE (OPT)
- RELIANCE SEP 1370 PE (OPT)
- MRF (NSE | EQ)

## Code Quality

### Best Practices
✅ Feature-based folder structure
✅ Separation of UI and business logic
✅ Const constructors throughout
✅ Immutable data models with Equatable
✅ Reusable, single-responsibility widgets
✅ Proper error handling
✅ Clean imports with barrel exports
✅ Comprehensive documentation and comments

### SOLID Principles
- **Single Responsibility**: Each widget, BLoC, and model has one clear purpose
- **Open/Closed**: Easy to extend with new features (e.g., new stock types)
- **Liskov Substitution**: State and Event hierarchies properly abstracted
- **Interface Segregation**: Minimal dependencies between components
- **Dependency Inversion**: BLoC provides abstraction for UI layer

## Getting Started

### Prerequisites
- Flutter SDK 3.11.1 or higher
- Dart SDK

### Installation

1. Navigate to project directory:
```bash
cd c:\trade
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Dependencies

- `flutter_bloc: ^8.1.3` - State management
- `equatable: ^2.0.5` - Value equality helper
- `cupertino_icons: ^1.0.8` - iOS-style icons

## Project Structure Summary

- **Total Files**: 14+ custom Dart files
- **Lines of Code**: ~1,200+
- **Custom Widgets**: 8
- **BLoC Files**: 3 (event, state, bloc)
- **Features**: Watchlist management with full CRUD operations

## License

This project is created for educational and demonstration purposes.

---

**Built with ❤️ using Flutter and BLoC Architecture**
