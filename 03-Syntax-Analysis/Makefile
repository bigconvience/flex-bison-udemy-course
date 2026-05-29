all: minimal_bison expr_grammar calculator full_calc

minimal_bison:
	flex minimal.l
	bison -d minimal.y
	gcc lex.yy.c minimal.tab.c -o minimal_bison

expr_grammar:
	flex expr_grammar.l
	bison -d expr_grammar.y
	gcc lex.yy.c expr_grammar.tab.c -o expr_grammar -lm

calculator:
	flex calc.l
	bison -d calc.y
	gcc lex.yy.c calc.tab.c -o calculator -lm

full_calc:
	flex full_calc.l
	bison -d full_calc.y
	gcc lex.yy.c full_calc.tab.c -o full_calc -lm

clean:
	rm -f lex.yy.c *.tab.c *.tab.h
	rm -f minimal_bison expr_grammar calculator full_calc