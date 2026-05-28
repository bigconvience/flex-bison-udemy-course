%{
// Include Bison-generated token header
#include "token_pass.tab.h"
#include <stdlib.h>   // For atof() function
%}

%%
    /* Match integer or floating-point numbers */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Match identifiers (variables/names) */
[a-zA-Z_][a-zA-Z0-9_]* {
    return ID;
}

    /* Return single-character operators directly */
[+\-*/=()] {
    return yytext[0];
}

    /* Ignore whitespace (space, tab) */
[ \t] ;

    /* Return NEWLINE to trigger Bison line rule */
\n {
    return '\n';
}

    /* Ignore single-line comments // ... */
"//".* ;

    /* Catch invalid or unrecognized characters */
. {
    fprintf(stderr, "Invalid character: %s\n", yytext);
}
%%

// Indicate no more input
int yywrap()
{
    return 1;
}