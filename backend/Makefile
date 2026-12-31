CXX ?= g++
CXXFLAGS ?= -std=c++17 -Wall -Wextra -Wpedantic -Iinclude
LDFLAGS ?=

BUILD_DIR = build
CORE_SRCS = src/json_helper.cpp src/database.cpp src/api_server.cpp
SERVER_BIN = $(BUILD_DIR)/checkiva_server.exe
TEST_BIN = $(BUILD_DIR)/backend_test.exe

.PHONY: all test run clean

all: $(SERVER_BIN)

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

$(SERVER_BIN): $(BUILD_DIR) $(CORE_SRCS) src/main.cpp
	$(CXX) $(CXXFLAGS) $(CORE_SRCS) src/main.cpp -o $(SERVER_BIN) $(LDFLAGS)

$(TEST_BIN): $(BUILD_DIR) $(CORE_SRCS) tests/backend_test.cpp
	$(CXX) $(CXXFLAGS) $(CORE_SRCS) tests/backend_test.cpp -o $(TEST_BIN) $(LDFLAGS)

test: $(TEST_BIN)
	./$(TEST_BIN)

run: $(SERVER_BIN)
	./$(SERVER_BIN) --self-test

clean:
	rm -rf $(BUILD_DIR)
