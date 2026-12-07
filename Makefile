CC = clang
CFLAGS = -Wall -Wextra -Wpedantic -fsanitize=address,undefined -fno-omit-frame-pointer
TARGET = build/main

sources := $(shell find src -name '*.c')

objects := $(sources:src/%.c=build/%.o)

all: $(TARGET)

$(TARGET): $(objects)
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $(objects) -o $@

build/%.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf build

.PHONY: all clean
