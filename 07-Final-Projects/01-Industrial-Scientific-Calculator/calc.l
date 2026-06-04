%{
#include "calc.tab.h"
#include <stdlib.h>
%}

%%
	/* Match integer or floating-point numeric constants */
[0-9]+\.[0-9]*|[0-9]+      { yylval.val = atof(yytext); return NUMBER; }

	/* Match single lowercase variable from a to z */
[a-z]                     { yylval.var = yytext[0]; return VAR; }

	/* Match arithmetic operators and syntax symbols */
[+\-*/()=]                { return yytext[0]; }

	/* Return newline character to terminate current statement */
\n                        { return '\n'; }

	/* Ignore whitespace characters including spaces and tabs */
[ \t]                     ;

	/* Handle invalid or unrecognized input characters */
.                         { printf("Invalid character\n"); }
%%

int yywrap(void) {
    return 1;
}