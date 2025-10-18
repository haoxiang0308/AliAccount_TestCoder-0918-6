# Makefile for C++ project

# Compiler
CXX = g++
# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g
# Source directory
SRCDIR = src
# Build directory
BUILDDIR = build
# Binary directory
BINDIR = bin
# Source files (assuming they are in the src directory)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)
# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)
# Executable name
TARGET = $(BINDIR)/main

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)

$(TARGET): $(OBJECTS)
	@mkdir -p $(BINDIR)
	$(CXX) $(OBJECTS) -o $(TARGET)
	@echo "Build completed: $(TARGET)"

$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test: build
	@echo "Running tests..."
	@if [ -f $(BINDIR)/test ]; then \
		$(BINDIR)/test; \
	else \
		@echo "No test executable found. Build your tests first."; \
	fi

# Clean target
.PHONY: clean
clean:
	@echo "Cleaning build files..."
	@rm -rf $(BUILDDIR) $(BINDIR)
	@echo "Clean completed"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests (requires test executable)"
	@echo "  clean - Remove build artifacts"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"