# Flex & Bison Build Automation
# Usage:
# make        - Build the project
# make run    - Build and run the parser
# make clean  - Remove all generated files

# Source files
BISON_SRC = hello.y
FLEX_SRC  = hello.l
TARGET    = parser

# Generated files
BISON_C   = $(BISON_SRC:.y=.tab.c)
BISON_H   = $(BISON_SRC:.y=.tab.h)
FLEX_C    = lex.yy.c

# Object files
OBJS      = $(BISON_C:.c=.o) $(FLEX_C:.c=.o)

# Tools
CC        = gcc
CFLAGS    = -Wall -Wextra
BISON     = bison -d
FLEX      = flex

# Default target
all: $(TARGET)

# Link executable
$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@

# Compile Bison parser
$(BISON_C) $(BISON_H): $(BISON_SRC)
	$(BISON) $(BISON_SRC)

# Compile Flex lexer
$(FLEX_C): $(FLEX_SRC)
	$(FLEX) $(FLEX_SRC)

# Generic C compile rule
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Build and run
run: all
	./$(TARGET)

# Clean all generated files
clean:
	rm -f $(TARGET) $(OBJS) $(BISON_C) $(BISON_H) $(FLEX_C) *.output

.PHONY: all clean run