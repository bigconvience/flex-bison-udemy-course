# Compiler
CC = gcc
# Compilation flags
CFLAGS = -Wall -g
# Math library
LIBS = -lm

# Build final executable
all: tac_compiler

# Link all object files
tac_compiler: ast_node.o symbol_table.o tac.o ast_tac.o
	flex tac_lexer.l
	bison -d tac_parser.y
	$(CC) $(CFLAGS) -o tac_compiler lex.yy.c tac_parser.tab.c ast_node.o symbol_table.o tac.o ast_tac.o $(LIBS)

# Compile AST module
ast_node.o: ast_node.c ast_node.h
	$(CC) $(CFLAGS) -c ast_node.c

# Compile symbol table
symbol_table.o: symbol_table.c symbol_table.h
	$(CC) $(CFLAGS) -c symbol_table.c

# Compile TAC module
tac.o: tac.c tac.h
	$(CC) $(CFLAGS) -c tac.c

# Compile AST-to-TAC translator
ast_tac.o: ast_tac.c ast_node.h tac.h
	$(CC) $(CFLAGS) -c ast_tac.c

# Clean generated files
clean:
	rm -f *.o
	rm -f lex.yy.c tac_parser.tab.c tac_parser.tab.h
	rm -f tac_compiler
	rm -rf *.dSYM