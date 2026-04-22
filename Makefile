# =====================================================
# Makefile para estudos de C
# Uso: make <nome>  |  make run-<nome>  |  make memcheck-<nome>
# =====================================================

CC = gcc
CFLAGS = -Wall -Wextra -Wpedantic -std=c11 -g -O0
LDFLAGS =

SRC = $(wildcard *.c)
BIN = $(SRC:.c=)

all: $(BIN)

%: %.c
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

run-%: %
	./$*

memcheck-%: %
	valgrind --leak-check=full --show-leak-kinds=all ./$*

debug-%: %
	gdb ./$*

clean:
	rm -f $(BIN)

.PHONY: all clean
