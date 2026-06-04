CC = gcc
CFLAGS = -Wall

all: sql_parser

sql_parser:
	flex sql.l
	bison -d sql.y
	$(CC) $(CFLAGS) -o sql_parser lex.yy.c sql.tab.c

clean:
	rm -f sql_parser lex.yy.c sql.tab.c sql.tab.h