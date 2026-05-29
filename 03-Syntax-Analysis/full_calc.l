%{
#include "full_calc.tab.h"
#include <stdlib.h>
%}

%%
    /* Match integer and floating-point numbers */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Match identifiers */
[a-zA-Z_][a-zA-Z0-9_]* {
    return ID;
}

    /* Match operators and symbols */
[+\-*/=();{}] {
    return yytext[0];
}

    /* Ignore space and tab */
[ \t] ;

    /* Return newline */
\n {
    return '\n';
}

    /* Ignore single-line comments */
"//".* ;

    /* Catch invalid characters */
. {
    fprintf(stderr, "Invalid character\n");
}
%%

int yywrap()
{
    return 1;
}