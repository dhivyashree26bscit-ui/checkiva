#pragma once

#include "database.hpp"
#include "models.hpp"
#include <string>

namespace checkiva {

class ApiServer {
public:
    explicit ApiServer(Database& db, int port = 8080);

    HttpResponse handleRequest(const HttpRequest& req);
    void listen();
    int port() const { return port_; }

private:
    Database& db_;
    int port_;
};

} // namespace checkiva
