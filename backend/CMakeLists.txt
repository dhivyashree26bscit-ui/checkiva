cmake_minimum_required(VERSION 3.16)
project(checkiva_backend LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

option(CHECKIVA_USE_FETCHCONTENT "Fetch nlohmann/json and cpp-httplib via CMake" ON)
option(CHECKIVA_USE_SQLITE3 "Link system SQLite3 library when available" ON)

add_library(checkiva_core STATIC
    src/json_helper.cpp
    src/database.cpp
    src/api_server.cpp
)
target_include_directories(checkiva_core PUBLIC include)

if(CHECKIVA_USE_SQLITE3)
    find_package(SQLite3)
    if(SQLite3_FOUND)
        message(STATUS "SQLite3 found: enabling USE_SQLITE3")
        target_compile_definitions(checkiva_core PUBLIC USE_SQLITE3)
        target_link_libraries(checkiva_core PUBLIC SQLite::SQLite3)
    else()
        message(WARNING "SQLite3 not found; building with in-memory fallback database.")
    endif()
endif()

if(CHECKIVA_USE_FETCHCONTENT)
    include(FetchContent)

    FetchContent_Declare(
        nlohmann_json
        GIT_REPOSITORY https://github.com/nlohmann/json.git
        GIT_TAG v3.11.3
    )
    FetchContent_MakeAvailable(nlohmann_json)
    target_compile_definitions(checkiva_core PUBLIC USE_NLOHMANN_JSON)
    target_link_libraries(checkiva_core PUBLIC nlohmann_json::nlohmann_json)

    FetchContent_Declare(
        httplib
        GIT_REPOSITORY https://github.com/yhirose/cpp-httplib.git
        GIT_TAG v0.18.3
    )
    FetchContent_MakeAvailable(httplib)
    target_compile_definitions(checkiva_core PUBLIC USE_HTTPLIB)
    target_link_libraries(checkiva_core PUBLIC httplib::httplib)
endif()

add_executable(checkiva_server src/main.cpp)
target_link_libraries(checkiva_server PRIVATE checkiva_core)

enable_testing()
add_executable(backend_test tests/backend_test.cpp)
target_link_libraries(backend_test PRIVATE checkiva_core)
add_test(NAME backend_test COMMAND backend_test)
