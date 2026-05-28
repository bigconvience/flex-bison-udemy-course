%{
#include <stdio.h>
%}

%%
    /* Match integer or floating-point numbers */
[0-9]+\.[0-9]+|[0-9]+ {
    printf("Detected number: %s\n", yytext);
}

    /* Match valid C-style identifiers (variables/names) */
[a-zA-Z_][a-zA-Z0-9_]* {
    printf("Detected identifier: %s\n", yytext);
}

    /* Match basic arithmetic operators */
[+\-*/=()] {
    printf("Detected operator: %s\n", yytext);
}

    /* Ignore whitespace (space, tab, newline) */
[ \t\n] ;

    /* Ignore single-line comments starting with // */
"//".* ;

    /* Catch unrecognized or invalid characters */
. {
    printf("Warning: unknown character %s\n", yytext);
}
%%

// Indicate end of input
int yywrap()
{
    return 1;
}