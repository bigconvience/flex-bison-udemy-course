CC = gcc
CFLAGS = -Wall

all: config

config:
	flex config.l
	bison -d config.y
	$(CC) $(CFLAGS) -o config lex.yy.c config.tab.c

clean:
	rm -f config *.tab.c *.tab.h lex.yy.c