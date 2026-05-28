%{
#include <stdio.h>
void yyerror(const char *s);
extern int yylex(void);
%}

// Dummy tokens to satisfy Bison (lexer prints directly)
%token NUMBER ID OP

%%
start
    : start token
    | start '\n'
    |
    ;

token
    : NUMBER
    | ID
    | OP
    ;
%%

void yyerror(const char *s)
{
    // Suppress errors for demo
}

int main()
{
    printf("=== Regex Pattern Matching Demo ===\n");
    yyparse();
    return 0;
}