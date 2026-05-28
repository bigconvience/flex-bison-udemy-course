%{
#include <stdio.h>

// Error handler declaration
void yyerror(const char *s);

// Reference Flex lexer function
extern int yylex(void);
%}

// Define semantic value type (used by Bison & Flex)
%union {
    double dval;
};

// Token type declarations
%token <dval> NUMBER    // NUMBER carries a double value
%token ID               // ID has no value

// Operator precedence & associativity
%left '+' '-'
%left '*' '/'

// Non-terminal type declarations
%type <dval> expr       // expr returns double

%%
// A line is an expression followed by newline
line
    : expr '\n' {
        printf("Result = %.2f\n", $1);
    }
    ;

// Expression grammar rules
expr
    : NUMBER                { $$ = $1; }
    | expr '+' expr         { $$ = $1 + $3; }
    | expr '-' expr         { $$ = $1 - $3; }
    | expr '*' expr         { $$ = $1 * $3; }
    | expr '/' expr         { $$ = $1 / $3; }
    | '(' expr ')'          { $$ = $2; }
    ;
%%

// Parser error handling function
void yyerror(const char *s)
{
    fprintf(stderr, "Syntax Error: %s\n", s);
}

// Program entry point
int main()
{
    printf("=== Token & Value Passing Demo ===\n");
    yyparse();
    return 0;
}