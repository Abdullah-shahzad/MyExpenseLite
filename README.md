# 💰 MyExpenseLite

A clean, modern **expense tracker** app built with **Flutter** — designed to help you manage your daily income and expenses with ease.

---

## ✨ Features

### 📋 Transaction Management (Full CRUD)
- **Add** new income or expense transactions
- **Edit** existing transactions with pre-filled forms
- **Delete** transactions with swipe-to-dismiss + confirmation dialog
- Fields: Title, Amount, Type (Income/Expense), Category, Date, Notes

### 🔍 Search & Filter
- Real-time **search by title**
- Filter by **transaction type** (Income / Expense / All)
- Filter by **category** via dropdown (Food, Travel, Bills, Shopping, Other)
- One-tap **clear all filters**

### 📊 Summary Dashboard
- **Balance card** with dynamic color (green for positive, red for negative)
- **Total Income** and **Total Expense** summary cards
- **Expense breakdown by category** with progress bars and percentages
- **Recent transactions** (last 5)
- **Quick stats** — total, income, and expense transaction counts

### 💾 Local Database
- **Hive** for fast, lightweight local storage
- Auto-generated type adapters with `hive_generator`
- Data persists across app restarts

### 🎨 UI/UX
- **Material 3** design with `useMaterial3: true`
- **Light & Dark mode** support (follows system theme)
- Teal color scheme with clean, readable typography
- Empty-state illustrations for both screens
- Responsive navigation bar with Transactions & Summary tabs

---

## 📱 Screens

| Screen | Description |
|--------|-------------|
| **Transaction List** | Main screen — search, filter, and manage all transactions |
| **Add/Edit Transaction** | Form screen for creating or updating a transaction |
| **Summary** | Dashboard with balance, totals, category breakdown, and recent activity |

---

## 🏗️ Architecture

```
lib/
├── main.dart                          # App entry point & theme setup
├── models/
│   ├── transaction_model.dart         # Data model with Hive annotations
│   └── transaction_model.g.dart       # Auto-generated Hive adapter
├── providers/
│   └── transaction_provider.dart      # State management (ChangeNotifier)
├── screens/
│   ├── transaction_list_screen.dart   # Transaction list with search/filter
│   ├── add_edit_transaction_screen.dart # Add/Edit form
│   └── summary_screen.dart           # Summary dashboard
└── services/
    └── database_service.dart          # Hive database operations
```

**State Management:** Provider (`ChangeNotifier`) for managing the transaction list, with `setState` used only for local UI elements (tabs, dropdowns).

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** (3.41.2) | Cross-platform UI framework |
| **Dart** (^3.11.0) | Programming language |
| **Hive** + **Hive Flutter** | Local NoSQL database |
| **Provider** | State management |
| **intl** | Date formatting |
| **uuid** | Unique ID generation |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.41.2 or later)
- Dart SDK (^3.11.0)
- Android Studio / VS Code

### Installation

```bash
# Clone the repository
git clone https://github.com/Abdullah-shahzad/MyExpenseLite.git
cd MyExpenseLite

# Install dependencies
flutter pub get

# Generate Hive adapters (if needed)
dart run build_runner build

# Run the app
flutter run
```

### Build APK

```bash
flutter build apk
```

The APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`.

---

## 📂 Dependencies

```yaml
dependencies:
  flutter: sdk
  cupertino_icons: ^1.0.8
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  provider: ^6.1.2
  intl: ^0.19.0
  uuid: ^4.5.1

dev_dependencies:
  flutter_lints: ^6.0.0
  hive_generator: ^2.0.1
  build_runner: ^2.4.13
```

---

## 👤 Author

**Abdullah Shahzad**

---

## 📄 License

This project is for academic/educational purposes.
