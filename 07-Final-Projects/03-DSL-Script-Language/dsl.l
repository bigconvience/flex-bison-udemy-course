%{
#include "dsl.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
	/* DSL print keyword */
print                   { return PRINT; }

	/* Variables a-z */
[a-z]                   { yylval.var = yytext[0]; return VAR; }

	/* Numbers */
[0-9]+\.[0-9]*|[0-9]+   { yylval.val = atof(yytext); return NUM; }

	/* Operators */
[+\-*/=]                { return yytext[0]; }

	/* Newline */
\n                      { return '\n'; }

	/* Whitespace */
[ \t\r]                 ;
%%

int yywrap(void) {
    return 1;
}