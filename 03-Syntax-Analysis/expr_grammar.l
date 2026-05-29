%{
#include "expr_grammar.tab.h"
#include <stdlib.h>
%}

%%
    /* Match integer and floating-point numbers */
[0-9]+\.[0-9]+|[0-9]+ {
    return NUMBER;
}

    /* Return operators and brackets directly */
[+\-*/()] {
    return yytext[0];
}

    /* Ignore space and tab */
[ \t] ;

    /* Return newline to parser */
\n {
    return '\n';
}

    /* Catch invalid characters */
. {
    fprintf(stderr, "Invalid character\n");
}
%%

int yywrap()
{
    return 1;
}