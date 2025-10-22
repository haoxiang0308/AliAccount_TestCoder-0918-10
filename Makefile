# Makefile with compile and clean targets

# Compiler and flags
CC = gcc
CFLAGS = -Wall -g

# Target executable name
TARGET = program

# Source files
SOURCES = main.c
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJECTS)

# Object compilation
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all (including dependencies)
clean-all: clean
	rm -f *.d

# Phony targets
.PHONY: all clean clean-all