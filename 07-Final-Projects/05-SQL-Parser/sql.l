%{
#include "sql.tab.h"
#include <string.h>
%}

%%
	/* SQL keywords */
SELECT                  { return SELECT; }
FROM                    { return FROM; }
WHERE                   { return WHERE; }

	/* Table & column names */
[a-zA-Z_][a-zA-Z0-9_]*  { yylval.str = strdup(yytext); return NAME; }

	/* Integer values */
[0-9]+                  { yylval.num = atoi(yytext); return NUM; }

	/* Operators and symbols */
"*"                     { return '*'; }
"="                     { return '='; }

	/* Ignore all whitespace */
[ \t\n\r]+              ;
%%

int yywrap(void) {
    return 1;
}