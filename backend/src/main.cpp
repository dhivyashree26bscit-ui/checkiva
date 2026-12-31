#include "api_server.hpp"
#include "database.hpp"

#include <cstring>
#include <iostream>

int main(int argc, char* argv[]) {
    checkiva::Database db("database/checkiva.db");
    if (!db.initialize()) {
        std::cerr << "Failed to initialize database: " << db.dbPath() << std::endl;
        return 1;
    }

    checkiva::ApiServer server(db, 8080);

    if (argc > 1 && std::strcmp(argv[1], "--self-test") == 0) {
        auto health = server.handleRequest({"GET", "/api/health", ""});
        auto create = server.handleRequest({
            "POST", "/api/items",
            R"({"title":"Verify setup","description":"Smoke test item"})"
        });
        auto list = server.handleRequest({"GET", "/api/items", ""});
        auto del = server.handleRequest({"DELETE", "/api/items/1", ""});

        std::cout << "GET /api/health -> " << health.status << " " << health.body << std::endl;
        std::cout << "POST /api/items -> " << create.status << " " << create.body << std::endl;
        std::cout << "GET /api/items -> " << list.status << " " << list.body << std::endl;
        std::cout << "DELETE /api/items/1 -> " << del.status << " " << del.body << std::endl;

        bool ok = (health.status == 200 && create.status == 201 &&
                   list.status == 200 && del.status == 200);
        return ok ? 0 : 1;
    }

    server.listen();
    return 0;
}
