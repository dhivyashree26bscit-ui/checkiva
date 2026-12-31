#pragma once

#include "models.hpp"
#include <string>
#include <vector>

namespace checkiva {

class JsonHelper {
public:
    static std::string escape(const std::string& input);
    static std::string itemToJson(const Item& item);
    static std::string itemsToJson(const std::vector<Item>& items);
    static std::string messageToJson(const std::string& key, const std::string& value);
    static bool parseItemFields(const std::string& json, std::string& title,
                                std::string& description, bool& is_completed);
};

} // namespace checkiva
