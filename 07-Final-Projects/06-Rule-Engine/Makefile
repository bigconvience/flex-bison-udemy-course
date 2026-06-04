CC = gcc
CFLAGS = -Wall
LIBS = -lm

all: formula_engine

formula_engine:
	flex formula.l
	bison -d formula.y
	$(CC) $(CFLAGS) -o formula_engine lex.yy.c formula.tab.c $(LIBS)

clean:
	rm -f formula_engine *.tab.c *.tab.h lex.yy.c