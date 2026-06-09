# Setup Instructions

## Flutter App

1. Install Flutter SDK 3.22 or newer.
2. Open this folder in VS Code or Android Studio.
3. Run:

```bash
flutter pub get
flutter run
```

If platform folders are missing because this project was generated from source files only, run:

```bash
flutter create .
flutter pub get
flutter run
```

## Java OOP Demo

Use Java 17 or newer.

From the project root:

```bash
javac -d java_backend/out $(find java_backend/src -name "*.java")
java -cp java_backend/out com.smartquizmaster.app.Main
```

On Windows PowerShell:

```powershell
$files = Get-ChildItem -Recurse java_backend/src -Filter *.java | ForEach-Object { $_.FullName }
javac -d java_backend/out $files
java -cp java_backend/out com.smartquizmaster.app.Main
```

## Demo Login

The Flutter app uses mock authentication:

- Email: `student@smartquiz.edu`
- Password: any value

Guest mode also opens the dashboard.
