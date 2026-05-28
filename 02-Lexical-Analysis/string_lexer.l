%{
#include <stdio.h>
%}

  // Exclusive start condition for parsing string literals
%x STRING

%%
    /* Enter string state when double quote is found */
\" {
    BEGIN(STRING);
    printf("Entering string state\n");
}

    /* Match characters inside quoted string */
<STRING>[^"] {
    printf("String content: %c\n", yytext[0]);
}

    /* Exit string state on closing double quote */
<STRING>\" {
    BEGIN(INITIAL);
    printf("Exiting string state\n");
}

    /* Ignore all other characters outside strings */
.|\n ;
%%

// End of input handler
int yywrap()
{
    return 1;
}