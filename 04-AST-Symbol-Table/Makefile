CC = gcc
CFLAGS = -Wall

all: ast_eval var_interp full_interp

# AST calculator
ast_eval: ast_node.o
    flex ast_lexer.l
    bison -d ast_parser.y
    $(CC) $(CFLAGS) lex.yy.c ast_parser.tab.c ast_node.o -o ast_eval -lm

# Variable interpreter
var_interp: ast_node.o symbol_table.o
    flex ast_lexer.l
    bison -d var_parser.y
    $(CC) $(CFLAGS) lex.yy.c var_parser.tab.c ast_node.o symbol_table.o -o var_interp -lm

# Full integrated interpreter
full_interp: ast_node.o symbol_table.o
    flex full_interp.l
    bison -d full_interp.y
    $(CC) $(CFLAGS) lex.yy.c full_interp.tab.c ast_node.o symbol_table.o -o full_interp -lm

ast_node.o: ast_node.c ast_node.h
    $(CC) $(CFLAGS) -c ast_node.c

symbol_table.o: symbol_table.c symbol_table.h
    $(CC) $(CFLAGS) -c symbol_table.c

clean:
    rm -f lex.yy.c *.tab.c *.tab.h *.o ast_eval var_interp full_interp