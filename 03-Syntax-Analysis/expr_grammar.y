%{
#include <stdio.h>
void yyerror(const char *s);
extern int yylex(void);
%}

// Define numeric token
%token NUMBER

// Define operator precedence and associativity
%left '+' '-'
%left '*' '/'

%%
// Top-level rule: a line is an expression plus newline
line
    : expr '\n'
    ;

// Expression rules with priority and parentheses
expr
    : '(' expr ')'
    | expr '+' expr
    | expr '-' expr
    | expr '*' expr
    | expr '/' expr
    | NUMBER
    ;
%%

void yyerror(const char *s)
{
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main()
{
    printf("=== Expression Grammar Demo ===\n");
    yyparse();
    return 0;
}