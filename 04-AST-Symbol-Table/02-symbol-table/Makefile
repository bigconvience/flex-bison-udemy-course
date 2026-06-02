CC = gcc
CFLAGS = -Wall
TARGET = var_interp

# Variable interpreter
all: ast_node.o symbol_table.o
	flex ast_lexer.l
	bison -d ast_parser.y
	$(CC) $(CFLAGS) lex.yy.c ast_parser.tab.c ast_node.o symbol_table.o -o $(TARGET) -lm

ast_node.o: ast_node.c ast_node.h
	$(CC) $(CFLAGS) -c ast_node.c

symbol_table.o: symbol_table.c symbol_table.h
	$(CC) $(CFLAGS) -c symbol_table.c

clean:
	rm -f lex.yy.c *.tab.c *.tab.h *.o $(TARGET)