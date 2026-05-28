%{
#include <stdio.h>
void yyerror(const char *s);
extern int yylex(void);
%}

%%
// Accept any input including quotes and newlines
start
    : start '\n'
    | start '"'
    |
    ;
%%

// Suppress error messages for demo
void yyerror(const char *s)
{
}

// Main function
int main()
{
    printf("=== String State Demo ===\n");
    yyparse();
    return 0;
}