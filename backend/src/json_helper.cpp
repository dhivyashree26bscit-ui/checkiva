#include "json_helper.hpp"

#ifdef USE_NLOHMANN_JSON
#include <nlohmann/json.hpp>
#endif

#include <sstream>

namespace checkiva {

std::string JsonHelper::escape(const std::string& input) {
    std::string out;
    out.reserve(input.size() + 8);
    for (char c : input) {
        switch (c) {
            case '"':  out += "\\\""; break;
            case '\\': out += "\\\\"; break;
            case '\b': out += "\\b"; break;
            case '\f': out += "\\f"; break;
            case '\n': out += "\\n"; break;
            case '\r': out += "\\r"; break;
            case '\t': out += "\\t"; break;
            default:   out += c; break;
        }
    }
    return out;
}

std::string JsonHelper::itemToJson(const Item& item) {
#ifdef USE_NLOHMANN_JSON
    nlohmann::json j = {
        {"id", item.id},
        {"title", item.title},
        {"description", item.description},
        {"is_completed", item.is_completed},
        {"created_at", item.created_at}
    };
    return j.dump();
#else
    std::ostringstream oss;
    oss << "{"
        << "\"id\":" << item.id << ","
        << "\"title\":\"" << escape(item.title) << "\","
        << "\"description\":\"" << escape(item.description) << "\","
        << "\"is_completed\":" << (item.is_completed ? "true" : "false") << ","
        << "\"created_at\":\"" << escape(item.created_at) << "\""
        << "}";
    return oss.str();
#endif
}

std::string JsonHelper::itemsToJson(const std::vector<Item>& items) {
    std::ostringstream oss;
    oss << "{\"items\":[";
    for (std::size_t i = 0; i < items.size(); ++i) {
        if (i > 0) oss << ",";
        oss << itemToJson(items[i]);
    }
    oss << "]}";
    return oss.str();
}

std::string JsonHelper::messageToJson(const std::string& key, const std::string& value) {
    return "{\"" + escape(key) + "\":\"" + escape(value) + "\"}";
}

static bool extractStringField(const std::string& json, const std::string& key, std::string& out) {
    std::string pattern = "\"" + key + "\"";
    auto pos = json.find(pattern);
    if (pos == std::string::npos) return false;
    pos = json.find(':', pos + pattern.size());
    if (pos == std::string::npos) return false;
    pos = json.find('"', pos + 1);
    if (pos == std::string::npos) return false;
    auto end = pos + 1;
    std::string result;
    while (end < json.size()) {
        if (json[end] == '\\' && end + 1 < json.size()) {
            result += json[end + 1];
            end += 2;
            continue;
        }
        if (json[end] == '"') {
            out = result;
            return true;
        }
        result += json[end++];
    }
    return false;
}

bool JsonHelper::parseItemFields(const std::string& json, std::string& title,
                                 std::string& description, bool& is_completed) {
#ifdef USE_NLOHMANN_JSON
    try {
        auto j = nlohmann::json::parse(json);
        if (j.contains("title") && j["title"].is_string()) {
            title = j["title"].get<std::string>();
        }
        if (j.contains("description") && j["description"].is_string()) {
            description = j["description"].get<std::string>();
        }
        if (j.contains("is_completed") && j["is_completed"].is_boolean()) {
            is_completed = j["is_completed"].get<bool>();
        }
        return !title.empty();
    } catch (...) {
        return false;
    }
#else
    extractStringField(json, "title", title);
    extractStringField(json, "description", description);
    is_completed = json.find("\"is_completed\":true") != std::string::npos ||
                   json.find("\"is_completed\": true") != std::string::npos;
    return !title.empty();
#endif
}

} // namespace checkiva
