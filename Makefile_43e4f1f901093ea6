# Makefile for compilation and cleanup

# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGET = program
SOURCES = $(wildcard *.c)
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compilation rule
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all including backups
cleanall: clean
	rm -f *~ *.bak *.tmp

# Help target
help:
	@echo "Available targets:"
	@echo "  all      - Build the program (default)"
	@echo "  clean    - Remove object files and executable"
	@echo "  cleanall - Remove all generated files"
	@echo "  help     - Show this help message"

.PHONY: all clean cleanall help