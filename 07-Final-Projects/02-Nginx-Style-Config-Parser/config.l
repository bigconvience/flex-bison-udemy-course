%{
#include "config.tab.h"
#include <string.h>
%}

%%
	/* Nginx configuration keywords */
server                  { return SERVER; }
listen                  { return LISTEN; }
root                    { return ROOT; }

	/* Match path strings */
[a-zA-Z0-9\/\._\-]+     { yylval.str = strdup(yytext); return STR; }

	/* Match port numbers */
[0-9]+                  { yylval.num = atoi(yytext); return NUM; }

	/* Syntax symbols */
"{"                     { return '{'; }
"}"                     { return '}'; }
";"                     { return ';'; }

	/* Ignore whitespace */
[ \t\n\r]+              ;

%%

int yywrap(void) {
    return 1;
}