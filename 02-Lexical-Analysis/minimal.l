%{
// Standard C header for input/output functions
#include <stdio.h>
%}

%%
    /* Match any single character and print it */
. {
    printf("Matched character: %s\n", yytext);
}

    /* Ignore newline characters */
\n { }
%%

// Required function: indicates no more input
int yywrap()
{
    return 1;
}