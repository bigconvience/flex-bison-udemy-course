CC = gcc
CFLAGS = -Wall

all: log_parser

log_parser:
	flex log.l
	bison -d log.y
	$(CC) $(CFLAGS) -o log_parser lex.yy.c log.tab.c

clean:
	rm -f log_parser lex.yy.c log.tab.c log.tab.h