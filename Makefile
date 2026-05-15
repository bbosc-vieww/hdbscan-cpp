CXX = g++
CXXFLAGS = -std=c++11 -Wall

# find all .cpp files (works in MSYS2 / Git Bash / MinGW)
SOURCES := $(shell find . -name "*.cpp")

# convert .cpp -> .o
OBJECTS := $(SOURCES:.cpp=.o)

TARGET = main.exe

.PHONY: all
all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

.PHONY: clean
clean:
	del /Q $(subst /,\,$(OBJECTS)) $(TARGET) 2>nul || true

