%{
#include "tac_parser.tab.h"
#include <stdlib.h>
#include <string.h>
%}

%%
    /* Match floating-point and integer numbers */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Match C-style identifiers (variables) */
[a-zA-Z_][a-zA-Z0-9_]* {
    strcpy(yylval.id, yytext);
    return ID;
}

    /* Pass operators, parentheses, and equals sign directly */
[+\-*/()=] {
    return yytext[0];
}

    /* Ignore whitespace */
[ \t] ;

    /* Newline terminates a statement */
\n {
    return '\n';
}

    /* Invalid character error */
. {
    fprintf(stderr, "Invalid character\n");
}
%%

// Required for Flex
int yywrap() {
    return 1;
}