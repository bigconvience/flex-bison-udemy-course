%{
#include "ast_parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
    /* Match numeric literals */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Match C‑style identifiers */
[a-zA-Z_][a-zA-Z0-9_]* {
    strcpy(yylval.id, yytext);
    return ID;
}

    /* Return operators and parentheses */
[+\-*/()=] {
    return yytext[0];
}

    /* Ignore spaces and tabs */
[ \t] ;

    /* Return newline to trigger line evaluation */
\n {
    return '\n';
}

    /* Catch invalid characters */
. {
    fprintf(stderr, "Invalid character\n");
}
%%

int yywrap() {
    return 1;
}