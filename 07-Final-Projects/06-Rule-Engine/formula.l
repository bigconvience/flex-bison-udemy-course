%{
#include "formula.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
	/* Built-in functions */
max                     { return MAX; }
min                     { return MIN; }
abs                     { return ABS; }

	/* Variables a-z */
[a-z]                   { yylval.var = yytext[0]; return VAR; }

	/* Numbers */
[0-9]+\.[0-9]*|[0-9]+   { yylval.val = atof(yytext); return NUM; }

	/* Operators */
[+\-*/(),=]             { return yytext[0]; }

	/* Ignore all whitespace */
[ \t\n\r]+              ;
%%

int yywrap(void) {
    return 1;
}