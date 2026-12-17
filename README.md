# Модульний контроль — Практичні завдання (Flutter + Dart)

Повний Flutter-проєкт із папкою `android` — можна збирати APK.

## Збірка APK
```bash
flutter pub get
flutter build apk --release
```

Готовий файл:
`build/app/outputs/flutter-apk/app-release.apk`

## Тести
```bash
flutter test
```

## Реалізовано
1. SearchHistoryService + екран
2. NotesRepository (JSON у documents)
3. UsersScreen з офлайн-кешем
4. Тести (unit + widget + MockClient)
