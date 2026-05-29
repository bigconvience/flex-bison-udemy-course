%{
// Import Bison token and union definition
#include "calc.tab.h"
#include <stdlib.h>
%}

%%
    /* Match numbers, convert to double and assign to union dval */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Return operators and brackets directly */
[+\-*/()] {
    return yytext[0];
}

    /* Ignore space and tab characters */
[ \t] ;

    /* Return newline to trigger line rule */
\n {
    return '\n';
}

    /* Prompt invalid character */
. {
    fprintf(stderr, "Invalid character input\n");
}
%%

int yywrap()
{
    return 1;
}