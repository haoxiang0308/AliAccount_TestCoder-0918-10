# Makefile for compiling a C program

CC = gcc
CFLAGS = -Wall -Wextra -std=c99
TARGET = program
SOURCE = main.c

# Default target
all: $(TARGET)

# Rule to compile the C program
$(TARGET): $(SOURCE)
	$(CC) $(CFLAGS) -o $(TARGET) $(SOURCE)

# Clean build artifacts
clean:
	rm -f $(TARGET)

# Install the program
install: $(TARGET)
	cp $(TARGET) /usr/local/bin/

.PHONY: all clean install