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

The repository currently includes no app screenshots. The descriptions above reflect the source implementation.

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

**State Management:** Provider (`ChangeNotifier`) for managing the transaction list, with `setState` used for local UI elements.

Transactions are stored locally in Hive. There is no backend, account login, or cloud-sync implementation included.

---

## 🛠️ Tech Stack

| Technology | Purpose |
|------------|---------|
| **Flutter** | Cross-platform UI framework; use an SDK compatible with the declared Dart constraint |
| **Dart** (^3.11.0) | Programming language |
| **Hive** + **Hive Flutter** | Local NoSQL database |
| **Provider** | State management |
| **intl** | Date formatting |
| **uuid** | Unique ID generation |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK bundling Dart compatible with `^3.11.0` (`>=3.11.0 <4.0.0`), as declared in [pubspec.yaml](./pubspec.yaml).
- [pubspec.lock](./pubspec.lock) also records a Flutter lower bound of `3.38.4`; the bundled Dart version must satisfy the constraint above.
- A configured target device or emulator. An editor such as Android Studio or VS Code is optional.

Check your local setup with `flutter --version`, `flutter doctor`, and `flutter devices`. Platform folders are included, but their presence is not evidence that every platform has been tested.

### Installation

```bash
# Clone the repository
git clone https://github.com/Abdullah-shahzad/MyExpenseLite.git
cd MyExpenseLite

# Install dependencies
flutter pub get

# Hive adapters are already committed. Regenerate only after model changes:
# dart run build_runner build --delete-conflicting-outputs

# Run on an available device (use flutter devices to list targets)
flutter run
```

### Build APK

```bash
flutter build apk
```

The APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`.

---

## 📂 Dependencies and verification

Use [pubspec.yaml](./pubspec.yaml) for dependency constraints and [pubspec.lock](./pubspec.lock) for resolved versions. The generated Hive adapter is already included at [transaction_model.g.dart](./lib/models/transaction_model.g.dart).

`test/widget_test.dart` is a smoke-test attempt, not a verified test suite. Its database service is constructed without initializing Hive before the app loads transactions, and its expected app-title text needs review. This documentation update does not change or run the test.

No cloud backup or synchronization is provided. Data persistence refers to the local Hive box.

---

## 👤 Author

**Abdullah Shahzad**

---

## 📄 License

This project is for academic/educational purposes. No license file is currently included.
