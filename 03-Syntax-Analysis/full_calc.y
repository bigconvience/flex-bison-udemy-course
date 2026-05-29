%{
#include <stdio.h>
void yyerror(const char *s);
extern int yylex(void);
%}

%union {
    double dval;
}

%token <dval> NUMBER
%token ID

%left '+' '-'
%left '*' '/'

%type <dval> expr

%%
start
    : start line
    |
    ;

line
    : expr '\n' {
        printf("Final Result = %.2f\n", $1);
    }
    | error '\n' {
        printf("Syntax error, please input again.\n");
    }
    ;

expr
    : NUMBER
    | expr '+' expr   { $$ = $1 + $3; }
    | expr '-' expr   { $$ = $1 - $3; }
    | expr '*' expr   { $$ = $1 * $3; }
    | expr '/' expr   { $$ = $1 / $3; }
    | '(' expr ')'    { $$ = $2; }
    ;
%%

void yyerror(const char *s)
{
    fprintf(stderr, "Parser Error: %s\n", s);
}

int main()
{
    printf("=== Integrated Flex & Bison Calculator ===\n");
    yyparse();
    return 0;
}