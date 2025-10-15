# Define the compiler
CXX = g++

# Define any compiler flags (e.g., -Wall for warnings, -g for debug info)
CXXFLAGS = -Wall -g

# Define the name of the executable
TARGET = my_program

# Define source files
SOURCES = main.cpp

# Define object files based on source files
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
all: $(TARGET)

# Build the target executable
$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJECTS)

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (example)
test:
	@echo "Running tests..."
	# Add your test commands here, e.g., ./run_tests

# Clean target to remove generated files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Phony targets for targets not associated with files
.PHONY: all test clean