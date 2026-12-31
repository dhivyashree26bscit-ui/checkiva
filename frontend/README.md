# Checkiva Frontend (Flutter)

Flutter client configured with:
- **REST API:** `http` (`lib/services/api_service.dart`)
- **JSON:** `json_annotation` + `json_serializable` + `build_runner`
- **SQLite:** `sqflite` + `sqflite_common_ffi` + `path` (`lib/services/database_service.dart`)
- **State Management:** `provider`
- **Assets:** `../assets/images/` and `../assets/icons/`

## Setup & Verify
```bash
cd frontend
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```
