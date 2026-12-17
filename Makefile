# Copyright 2023 Dumitrascu Filip Teodor

# compiler setup
CC=gcc
CFLAGS=-Wall -Wextra -Wshadow -std=c99

# define targets
TARGETS=my_octave

build:
	$(CC) $(CFLAGS) *.c -o my_octave

clean:
	rm -f $(TARGETS)

.PHONY: clean
