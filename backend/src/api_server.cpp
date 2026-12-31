#include "api_server.hpp"
#include "json_helper.hpp"

#ifdef USE_HTTPLIB
#include <httplib.h>
#endif

#include <cstdlib>
#include <iostream>

namespace checkiva {

ApiServer::ApiServer(Database& db, int port) : db_(db), port_(port) {}

static bool parseIdFromPath(const std::string& path, const std::string& prefix, int& id) {
    if (path.rfind(prefix, 0) != 0) return false;
    std::string idPart = path.substr(prefix.size());
    if (idPart.empty()) return false;
    for (char c : idPart) {
        if (c < '0' || c > '9') return false;
    }
    id = std::atoi(idPart.c_str());
    return id > 0;
}

HttpResponse ApiServer::handleRequest(const HttpRequest& req) {
    if (req.method == "GET" && req.path == "/api/health") {
        return {200, "application/json",
                std::string("{\"status\":\"ok\",\"service\":\"checkiva-backend\",\"sqlite\":") +
                    (db_.usingSqlite() ? "true" : "false") + "}"};
    }

    if (req.method == "GET" && req.path == "/api/items") {
        return {200, "application/json", JsonHelper::itemsToJson(db_.getAllItems())};
    }

    if (req.method == "POST" && req.path == "/api/items") {
        std::string title, description;
        bool isCompleted = false;
        if (!JsonHelper::parseItemFields(req.body, title, description, isCompleted)) {
            return {400, "application/json", JsonHelper::messageToJson("error", "title is required")};
        }
        Item created = db_.createItem(title, description);
        return {201, "application/json", JsonHelper::itemToJson(created)};
    }

    int itemId = 0;
    if (req.method == "PUT" && parseIdFromPath(req.path, "/api/items/", itemId)) {
        std::string title, description;
        bool isCompleted = false;
        if (!JsonHelper::parseItemFields(req.body, title, description, isCompleted)) {
            return {400, "application/json", JsonHelper::messageToJson("error", "title is required")};
        }
        if (!db_.updateItem(itemId, title, description, isCompleted)) {
            return {404, "application/json", JsonHelper::messageToJson("error", "item not found")};
        }
        return {200, "application/json", JsonHelper::messageToJson("status", "updated")};
    }

    if (req.method == "DELETE" && parseIdFromPath(req.path, "/api/items/", itemId)) {
        if (!db_.deleteItem(itemId)) {
            return {404, "application/json", JsonHelper::messageToJson("error", "item not found")};
        }
        return {200, "application/json", JsonHelper::messageToJson("status", "deleted")};
    }

    return {404, "application/json", JsonHelper::messageToJson("error", "route not found")};
}

void ApiServer::listen() {
#ifdef USE_HTTPLIB
    httplib::Server svr;
    svr.Get("/api/health", [this](const httplib::Request&, httplib::Response& res) {
        auto r = handleRequest({"GET", "/api/health", ""});
        res.status = r.status;
        res.set_content(r.body, r.content_type);
    });
    svr.Get("/api/items", [this](const httplib::Request&, httplib::Response& res) {
        auto r = handleRequest({"GET", "/api/items", ""});
        res.status = r.status;
        res.set_content(r.body, r.content_type);
    });
    svr.Post("/api/items", [this](const httplib::Request& req, httplib::Response& res) {
        auto r = handleRequest({"POST", "/api/items", req.body});
        res.status = r.status;
        res.set_content(r.body, r.content_type);
    });
    svr.Put(R"(/api/items/(\d+))", [this](const httplib::Request& req, httplib::Response& res) {
        auto r = handleRequest({"PUT", "/api/items/" + req.matches[1].str(), req.body});
        res.status = r.status;
        res.set_content(r.body, r.content_type);
    });
    svr.Delete(R"(/api/items/(\d+))", [this](const httplib::Request& req, httplib::Response& res) {
        auto r = handleRequest({"DELETE", "/api/items/" + req.matches[1].str(), ""});
        res.status = r.status;
        res.set_content(r.body, r.content_type);
    });
    std::cout << "Checkiva C++ REST API listening on http://127.0.0.1:" << port_ << std::endl;
    svr.listen("127.0.0.1", port_);
#else
    std::cout << "Checkiva backend built without cpp-httplib (USE_HTTPLIB not defined)." << std::endl;
    std::cout << "Configure with CMake + FetchContent or install cpp-httplib to bind port "
              << port_ << "." << std::endl;
    std::cout << "Run with --self-test to verify REST routing, JSON, and database layers." << std::endl;
#endif
}

} // namespace checkiva
