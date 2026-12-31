# Checkiva Backend (C++17)

REST API backend with optional native integration for:
- **SQLite:** `sqlite3` (`-DUSE_SQLITE3`)
- **JSON:** `nlohmann/json` (`-DUSE_NLOHMANN_JSON`)
- **REST API:** `cpp-httplib` (`-DUSE_HTTPLIB`)

## Endpoints
- `GET /api/health`
- `GET /api/items`
- `POST /api/items`
- `PUT /api/items/:id`
- `DELETE /api/items/:id`

## Build & Verify
With **CMake** (fetches `nlohmann/json` & `cpp-httplib` and detects system `SQLite3`):
```bash
cmake -S backend -B backend/build
cmake --build backend/build
ctest --test-dir backend/build --output-on-failure
```

With **GNU Make / g++** (zero external dependencies fallback for local verification):
```bash
make -C backend test
make -C backend run
```
