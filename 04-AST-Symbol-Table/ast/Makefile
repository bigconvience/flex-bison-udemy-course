CC = gcc
TARGET = ast_eval

all: ast_node.o
	flex ast_lexer.l
	bison -d ast_parser.y
	$(CC) lex.yy.c ast_parser.tab.c ast_node.o -o $(TARGET) -lm

ast_node.o: ast_node.c ast_node.h
	$(CC) -c ast_node.c

clean:
	rm -f lex.yy.c *.tab.c *.tab.h *.o $(TARGET)