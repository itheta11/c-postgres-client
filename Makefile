CC = gcc
CFLAGS = -fsanitize=address -O2 -Wall -Wextra -Wpedantic -g
INCLUDES = -Iinclude
SRCDIR = src
BUILDDIR = build
BINDIR = bin
TARGET = $(BINDIR)/main
SOURCES = $(wildcard $(SRCDIR)/*.c)
OBJS = $(patsubst $(SRCDIR)/%.c,$(BUILDDIR)/%.o,$(SOURCES))

all: prepare $(TARGET)

prepare:
	mkdir -p $(BUILDDIR) $(BINDIR)

$(BUILDDIR)/%.o: $(SRCDIR)/%.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) $^ -o $@
	
clean:
	rm -rf $(BUILDDIR) $(BINDIR)

.PHONY: all clean prepare
