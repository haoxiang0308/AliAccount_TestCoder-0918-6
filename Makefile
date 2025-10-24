# Makefile for C++ project
# This Makefile provides build, test, and clean targets

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
LDFLAGS = 
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: build

# Build target
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET) $(LDFLAGS)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: build
	@echo "Running tests..."
	@if [ -f ./test ]; then \
		./test; \
	else \
		echo "No test executable found. Consider implementing tests."; \
	fi

# Clean target
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(OBJECTS) $(TARGET) core

# Additional clean for test artifacts if needed
clean-all: clean
	rm -f test

.PHONY: all build test clean clean-all