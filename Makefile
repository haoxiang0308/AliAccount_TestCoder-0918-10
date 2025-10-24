# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Target executable name
TARGET = main

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target name
TEST_TARGET = test

# Build target
build: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: $(TEST_TARGET)
	./$(TEST_TARGET)

$(TEST_TARGET): test.cpp $(filter-out main.o, $(OBJECTS))
	$(CXX) $(CXXFLAGS) $^ -o $(TEST_TARGET)

# Clean target
clean:
	rm -f *.o $(TARGET) $(TEST_TARGET)

# Erlang targets
ERLC = erlc
ERL = erl
ERL_FLAGS = -pa .

compile_erlang:
	$(ERLC) *.erl

run_erlang: compile_erlang
	$(ERL) $(ERL_FLAGS) -eval "application:start(app_sup_tree_17567c732e4b456e)" -noshell

# Phony targets
.PHONY: build test clean compile_erlang run_erlang