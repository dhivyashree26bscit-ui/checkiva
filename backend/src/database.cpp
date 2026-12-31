#include "database.hpp"

#ifdef USE_SQLITE3
#include <sqlite3.h>
#endif

#include <algorithm>
#include <ctime>
#include <iomanip>
#include <sstream>

namespace checkiva {

static std::string currentTimestamp() {
    std::time_t now = std::time(nullptr);
    std::tm tmBuf{};
#ifdef _WIN32
    gmtime_s(&tmBuf, &now);
#else
    gmtime_r(&now, &tmBuf);
#endif
    std::ostringstream oss;
    oss << std::put_time(&tmBuf, "%Y-%m-%dT%H:%M:%SZ");
    return oss.str();
}

Database::Database(const std::string& dbPath) : dbPath_(dbPath) {}

Database::~Database() {
#ifdef USE_SQLITE3
    if (sqliteHandle_) {
        sqlite3_close(static_cast<sqlite3*>(sqliteHandle_));
        sqliteHandle_ = nullptr;
    }
#endif
}

bool Database::initialize() {
#ifdef USE_SQLITE3
    sqlite3* db = nullptr;
    if (sqlite3_open(dbPath_.c_str(), &db) != SQLITE_OK) {
        if (db) sqlite3_close(db);
        return false;
    }
    const char* schemaSql =
        "CREATE TABLE IF NOT EXISTS items ("
        "id INTEGER PRIMARY KEY AUTOINCREMENT,"
        "title TEXT NOT NULL,"
        "description TEXT DEFAULT '',"
        "is_completed INTEGER NOT NULL DEFAULT 0,"
        "created_at TEXT NOT NULL"
        ");";
    char* errMsg = nullptr;
    if (sqlite3_exec(db, schemaSql, nullptr, nullptr, &errMsg) != SQLITE_OK) {
        if (errMsg) sqlite3_free(errMsg);
        sqlite3_close(db);
        return false;
    }
    sqliteHandle_ = db;
    usingSqlite_ = true;
    return true;
#else
    usingSqlite_ = false;
    return true;
#endif
}

std::vector<Item> Database::getAllItems() const {
#ifdef USE_SQLITE3
    std::vector<Item> result;
    if (!sqliteHandle_) return result;
    const char* sql = "SELECT id, title, description, is_completed, created_at FROM items ORDER BY id DESC;";
    sqlite3_stmt* stmt = nullptr;
    if (sqlite3_prepare_v2(static_cast<sqlite3*>(sqliteHandle_), sql, -1, &stmt, nullptr) == SQLITE_OK) {
        while (sqlite3_step(stmt) == SQLITE_ROW) {
            Item item;
            item.id = sqlite3_column_int(stmt, 0);
            item.title = reinterpret_cast<const char*>(sqlite3_column_text(stmt, 1));
            const unsigned char* desc = sqlite3_column_text(stmt, 2);
            item.description = desc ? reinterpret_cast<const char*>(desc) : "";
            item.is_completed = sqlite3_column_int(stmt, 3) != 0;
            item.created_at = reinterpret_cast<const char*>(sqlite3_column_text(stmt, 4));
            result.push_back(std::move(item));
        }
        sqlite3_finalize(stmt);
    }
    return result;
#else
    return items_;
#endif
}

Item Database::createItem(const std::string& title, const std::string& description) {
    Item item;
    item.title = title;
    item.description = description;
    item.is_completed = false;
    item.created_at = currentTimestamp();

#ifdef USE_SQLITE3
    if (sqliteHandle_) {
        const char* sql = "INSERT INTO items (title, description, is_completed, created_at) VALUES (?, ?, 0, ?);";
        sqlite3_stmt* stmt = nullptr;
        if (sqlite3_prepare_v2(static_cast<sqlite3*>(sqliteHandle_), sql, -1, &stmt, nullptr) == SQLITE_OK) {
            sqlite3_bind_text(stmt, 1, item.title.c_str(), -1, SQLITE_TRANSIENT);
            sqlite3_bind_text(stmt, 2, item.description.c_str(), -1, SQLITE_TRANSIENT);
            sqlite3_bind_text(stmt, 3, item.created_at.c_str(), -1, SQLITE_TRANSIENT);
            if (sqlite3_step(stmt) == SQLITE_DONE) {
                item.id = static_cast<int>(sqlite3_last_insert_rowid(static_cast<sqlite3*>(sqliteHandle_)));
            }
            sqlite3_finalize(stmt);
        }
        return item;
    }
#endif
    item.id = nextId_++;
    items_.push_back(item);
    return item;
}

bool Database::updateItem(int id, const std::string& title, const std::string& description, bool isCompleted) {
#ifdef USE_SQLITE3
    if (sqliteHandle_) {
        const char* sql = "UPDATE items SET title = ?, description = ?, is_completed = ? WHERE id = ?;";
        sqlite3_stmt* stmt = nullptr;
        bool ok = false;
        if (sqlite3_prepare_v2(static_cast<sqlite3*>(sqliteHandle_), sql, -1, &stmt, nullptr) == SQLITE_OK) {
            sqlite3_bind_text(stmt, 1, title.c_str(), -1, SQLITE_TRANSIENT);
            sqlite3_bind_text(stmt, 2, description.c_str(), -1, SQLITE_TRANSIENT);
            sqlite3_bind_int(stmt, 3, isCompleted ? 1 : 0);
            sqlite3_bind_int(stmt, 4, id);
            ok = sqlite3_step(stmt) == SQLITE_DONE && sqlite3_changes(static_cast<sqlite3*>(sqliteHandle_)) > 0;
            sqlite3_finalize(stmt);
        }
        return ok;
    }
#endif
    for (auto& item : items_) {
        if (item.id == id) {
            item.title = title;
            item.description = description;
            item.is_completed = isCompleted;
            return true;
        }
    }
    return false;
}

bool Database::deleteItem(int id) {
#ifdef USE_SQLITE3
    if (sqliteHandle_) {
        const char* sql = "DELETE FROM items WHERE id = ?;";
        sqlite3_stmt* stmt = nullptr;
        bool ok = false;
        if (sqlite3_prepare_v2(static_cast<sqlite3*>(sqliteHandle_), sql, -1, &stmt, nullptr) == SQLITE_OK) {
            sqlite3_bind_int(stmt, 1, id);
            ok = sqlite3_step(stmt) == SQLITE_DONE && sqlite3_changes(static_cast<sqlite3*>(sqliteHandle_)) > 0;
            sqlite3_finalize(stmt);
        }
        return ok;
    }
#endif
    auto it = std::remove_if(items_.begin(), items_.end(),
                             [id](const Item& item) { return item.id == id; });
    if (it == items_.end()) return false;
    items_.erase(it, items_.end());
    return true;
}

} // namespace checkiva
