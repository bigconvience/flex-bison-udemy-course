CC = gcc
CFLAGS = -Wall

all: dsl

dsl:
	flex dsl.l
	bison -d dsl.y
	$(CC) $(CFLAGS) -o dsl lex.yy.c dsl.tab.c

clean:
	rm -f dsl *.tab.c *.tab.h lex.yy.c