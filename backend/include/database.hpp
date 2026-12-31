#pragma once

#include "models.hpp"
#include <string>
#include <vector>

namespace checkiva {

class Database {
public:
    explicit Database(const std::string& dbPath = "database/checkiva.db");
    ~Database();

    bool initialize();
    std::vector<Item> getAllItems() const;
    Item createItem(const std::string& title, const std::string& description);
    bool updateItem(int id, const std::string& title, const std::string& description, bool isCompleted);
    bool deleteItem(int id);
    std::string dbPath() const { return dbPath_; }
    bool usingSqlite() const { return usingSqlite_; }

private:
    std::string dbPath_;
    bool usingSqlite_ = false;
    int nextId_ = 1;
    std::vector<Item> items_;
#ifdef USE_SQLITE3
    void* sqliteHandle_ = nullptr;
#endif
};

} // namespace checkiva
