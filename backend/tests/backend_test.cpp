#include "api_server.hpp"
#include "database.hpp"

#include <cassert>
#include <iostream>

int main() {
    checkiva::Database db(":memory:");
    assert(db.initialize());

    checkiva::ApiServer server(db, 8080);

    // Health check
    auto r1 = server.handleRequest({"GET", "/api/health", ""});
    assert(r1.status == 200);
    assert(r1.body.find("\"status\":\"ok\"") != std::string::npos);

    // Create item
    auto r2 = server.handleRequest({
        "POST", "/api/items",
        R"({"title":"First Task","description":"Checkiva C++ test"})"
    });
    assert(r2.status == 201);
    assert(r2.body.find("\"id\":1") != std::string::npos);

    // Reject missing title
    auto rBad = server.handleRequest({"POST", "/api/items", R"({"description":"oops"})"});
    assert(rBad.status == 400);

    // List items
    auto r3 = server.handleRequest({"GET", "/api/items", ""});
    assert(r3.status == 200);
    assert(r3.body.find("First Task") != std::string::npos);

    // Update item
    auto r4 = server.handleRequest({
        "PUT", "/api/items/1",
        R"({"title":"Updated Task","description":"Done","is_completed":true})"
    });
    assert(r4.status == 200);

    // Delete item
    auto r5 = server.handleRequest({"DELETE", "/api/items/1", ""});
    assert(r5.status == 200);

    // Deleting again returns 404
    auto r6 = server.handleRequest({"DELETE", "/api/items/1", ""});
    assert(r6.status == 404);

    std::cout << "All 7 Checkiva backend tests PASSED." << std::endl;
    return 0;
}
