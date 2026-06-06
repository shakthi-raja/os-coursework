CC := gcc
CFLAGS := -Wall -Wextra -std=gnu11 -pthread
BUILD_DIR := build
SOURCES := $(shell find . -path ./$(BUILD_DIR) -prune -o -name '*.c' -print)
TARGETS := $(patsubst ./%.c,$(BUILD_DIR)/%,$(SOURCES))

.PHONY: all clean list

all: $(TARGETS)

$(BUILD_DIR)/%: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) $< -o $@

list:
	@printf '%s\n' $(TARGETS)

clean:
	rm -rf $(BUILD_DIR)
