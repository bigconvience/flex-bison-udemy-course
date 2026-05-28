%{
// Standard input/output library
#include <stdio.h>

// Error handler declaration
void yyerror(const char *s);

// Declare Flex's token scanner function
extern int yylex(void);
%}

%%
// Top-level grammar rule: accept any input sequence
start
    : start '\n'        // Accept newlines
    | start '.'         // Accept any character
    |                   // Empty input (valid)
    ;
%%

// Bison error handling function
void yyerror(const char *s)
{
    fprintf(stderr, "Parser notice: %s\n", s);
}

// Program entry point
int main()
{
    printf("=== Minimal Flex + Bison Demo ===\n");
    printf("Type any character and press Enter\n\n");

    // Start parsing
    yyparse();
    return 0;
}