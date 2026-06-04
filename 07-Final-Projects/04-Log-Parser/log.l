%{
#include "log.tab.h"
#include <string.h>
%}

%%
	/* Match timestamp [xxx] first */
\[[^\]]*\]              { yylval.str = strdup(yytext); return TIME; }

	/* Log levels */
ERROR                   { yylval.str = strdup(yytext); return LEVEL; }
WARN                    { yylval.str = strdup(yytext); return LEVEL; }
INFO                    { yylval.str = strdup(yytext); return LEVEL; }

	/* Status code */
[0-9]+                  { yylval.str = strdup(yytext); return CODE; }

	/* Log message (last rule) */
[^ \t\n\r]+             { yylval.str = strdup(yytext); return MSG; }

	/* Ignore whitespace */
[ \t\n\r]+              ;
%%

int yywrap(void) {
    return 1;
}