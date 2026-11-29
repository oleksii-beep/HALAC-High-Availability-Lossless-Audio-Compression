CXX ?= c++
CC ?= cc
CXXFLAGS ?= -O2 -std=gnu++17 -pthread
CFLAGS ?= -O2
BUILD_DIR ?= build

C_SOURCES := $(wildcard FSE/*.c) XXH3/xxhash.c
C_OBJECTS := $(patsubst %.c,$(BUILD_DIR)/%.o,$(C_SOURCES))
PROGRAMS := $(BUILD_DIR)/halac-encode $(BUILD_DIR)/halac-decode

.PHONY: all clean

all: $(PROGRAMS)

$(BUILD_DIR)/halac-encode: halac_encode_v.0.2.9.cpp halac_encode_v.0.2.9.h $(C_OBJECTS)
	$(CXX) $(CXXFLAGS) $< $(C_OBJECTS) -o $@

$(BUILD_DIR)/halac-decode: halac_decode_v.0.2.9.cpp halac_decode_v.0.2.9.h $(C_OBJECTS)
	$(CXX) $(CXXFLAGS) $< $(C_OBJECTS) -o $@

$(BUILD_DIR)/%.o: %.c
	mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILD_DIR)
