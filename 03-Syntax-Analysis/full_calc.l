%{
#include "full_calc.tab.h"
#include <stdlib.h>
%}

%%
    /* Match integer (123) and floating‑point numbers (123.45), store value in union and return token NUMBER */
[0-9]+\.[0-9]+|[0-9]+ {
    yylval.dval = atof(yytext);
    return NUMBER;
}

    /* Match identifier, such as variable names: x, val, my_var, just return token ID without value temporarily */
[a-zA-Z_][a-zA-Z0-9_]* {
    return ID;
}

    /* Recognize arithmetic operators and punctuation symbols, return ASCII character directly as token */
[+\-*/=();{}] {
    return yytext[0];
}

    /* Skip space and tab characters, these whitespace will not be sent to Bison parser */
[ \t] ;

    /* Return newline character to Bison, newline marks end of one input line for interactive mode */
\n {
    return '\n';
}

    /* Ignore whole single‑line comments starting with //, discard comment content completely */
"//".* ;

    /* Handle unexpected characters like #, @, $ which are not defined in our grammar */
. {
    fprintf(stderr, "Invalid character\n");
}
%%

/* yywrap function: return 1 means end‑of‑file reached, stop lexing */
int yywrap()
{
    return 1;
}