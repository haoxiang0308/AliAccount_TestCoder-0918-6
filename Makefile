# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target name
TEST_TARGET = test

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f $(TEST_TARGET) ]; then \
		./$(TEST_TARGET); \
	else \
		echo "No test executable found. Please create a test program named $(TEST_TARGET)."; \
	fi

# Clean target
clean:
	@echo "Cleaning up..."
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including test executable)
clean-all: clean
	rm -f $(TEST_TARGET)

# Help target
help:
	@echo "Available targets:"
	@echo "  all      - Build the project (default)"
	@echo "  build    - Build the project"
	@echo "  test     - Run tests"
	@echo "  clean    - Remove object files and executable"
	@echo "  clean-all - Remove all build artifacts including test executable"
	@echo "  help     - Show this help message"

.PHONY: all build test clean clean-all help