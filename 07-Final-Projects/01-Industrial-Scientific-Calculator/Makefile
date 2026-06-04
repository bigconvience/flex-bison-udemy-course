# Compiler configuration
CC = gcc
CFLAGS = -Wall
LIBS = -lm

# Build the final executable
all: calc

# Compile flex and bison files, then link
calc:
	flex calc.l
	bison -d calc.y
	$(CC) $(CFLAGS) -o calc lex.yy.c calc.tab.c $(LIBS)

# Clean all generated files
clean:
	rm -f calc *.tab.c *.tab.h lex.yy.c