#pragma once

#include <string>

namespace checkiva {

struct Item {
    int id = 0;
    std::string title;
    std::string description;
    bool is_completed = false;
    std::string created_at;
};

struct HttpRequest {
    std::string method;
    std::string path;
    std::string body;
};

struct HttpResponse {
    int status = 200;
    std::string content_type = "application/json";
    std::string body;
};

} // namespace checkiva
