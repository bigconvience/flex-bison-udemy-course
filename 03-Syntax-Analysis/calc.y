%{
#include <stdio.h>
void yyerror(const char *s);
extern int yylex(void);
%}

// Define semantic value structure
%union {
    double dval;
}

// Bind token to double type
%token <dval> NUMBER

// Operator precedence and associativity
%left '+' '-'
%left '*' '/'

// Bind non-terminal expr to double type
%type <dval> expr

%%
// A complete line: expression + newline, output result
line
    : expr '\n' {
        printf("Calculate Result = %.2f\n", $1);
    }
    ;

// Expression rules with calculation actions
expr
    : NUMBER                { $$ = $1; }
    | expr '+' expr         { $$ = $1 + $3; }
    | expr '-' expr         { $$ = $1 - $3; }
    | expr '*' expr         { $$ = $1 * $3; }
    | expr '/' expr         { $$ = $1 / $3; }
    | '(' expr ')'          { $$ = $2; }
    ;
%%

void yyerror(const char *s)
{
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main()
{
    printf("=== Full Function Calculator ===\n");
    printf("Input arithmetic expression to calculate:\n");
    yyparse();
    return 0;
}