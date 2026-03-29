# Flutter UI Lab

**Student :** Abdul Hadi Arbi | **Roll No:** 20k-1069

## Projects Included
| # | Task | Description |
|---|------|-------------|
| 1 | ToDo List | Task manager with categories, priorities, progress bar, swipe-to-delete |
| 2 | Gmail | Email inbox UI with tabs, drawer, compose FAB, stars |
| 3 | WhatsApp | Chat, Status & Calls tabs with online indicators, tick icons |

## How to Run

### Prerequisites
- Flutter SDK installed → https://docs.flutter.dev/get-started/install
- Android Studio or VS Code with Flutter extension
- Android emulator or physical device

### Steps

```bash
# 1. Unzip and enter the folder
cd flutter_lab

# 2. Get dependencies
flutter pub get

# 3. Run on your connected device / emulator
flutter run
```

> The app opens a **Launcher screen** — tap any card to open that UI.

## Project Structure

```
flutter_lab/
├── lib/
│   ├── main.dart              ← Launcher / Home screen
│   └── screens/
│       ├── todo_list.dart     ← Task 1: ToDo List UI
│       ├── gmail_home.dart    ← Task 2: Gmail UI
│       └── whatsapp_home.dart ← Task 3: WhatsApp UI
├── android/                   ← Android project files
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

## Widgets Used

- `Scaffold`, `AppBar`, `Drawer`
- `TabBar`, `TabBarView`, `DefaultTabController`
- `ListView`, `ListTile`, `Dismissible`
- `FloatingActionButton` (normal & extended)
- `CircleAvatar`, `Stack`, `Positioned`
- `LinearProgressIndicator`
- `FilterChip`, `ChoiceChip`
- `ModalBottomSheet`, `TextField`
- `NavigationBar`, `PopupMenuButton`
- `SweepGradient`, `LinearGradient`
- `AnimatedBuilder`, `Transform`
- `Card`, `Container`, `Row`, `Column`, `Icon`, `Badge`
