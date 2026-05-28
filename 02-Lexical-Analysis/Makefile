all: minimal regex token string

minimal:
	flex minimal.l
	bison -d minimal.y
	gcc lex.yy.c minimal.tab.c -o minimal_demo

regex:
	flex regex_demo.l
	bison -d regex_demo.y
	gcc lex.yy.c regex_demo.tab.c -o regex_demo

token:
	flex token_pass.l
	bison -d token_pass.y
	gcc lex.yy.c token_pass.tab.c -o token_pass -lm

string:
	flex string_lexer.l
	bison -d string_lexer.y
	gcc lex.yy.c string_lexer.tab.c -o string_lexer

clean:
	rm -f lex.yy.c *.tab.c *.tab.h
	rm -f minimal_demo regex_demo token_pass string_lexer