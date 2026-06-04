%{
#include <stdio.h>

/* Symbol table to store values for 26 variables (a-z) */
double sym_table[26];

/* Function declarations */
int yylex(void);
void yyerror(const char *s);
%}

/* Define semantic value types */
%union {
    double val;
    int var;
}

/* Token type definitions */
%token <val> NUMBER
%token <var> VAR

/* Non-terminal type definitions */
%type <val> expr
%type <val> stmt

/* Operator precedence and associativity rules */
%left '+' '-'
%left '*' '/'

%%
/* Top-level rule: accept multiple lines of input */
input
    : /* empty */
    | input stmt '\n'
    ;

/* Statement rule: expression or variable assignment */
stmt
    : expr              { printf("Result = %.2f\n", $1); }
    | VAR '=' expr      { sym_table[$1 - 'a'] = $3; }
    ;

/* Arithmetic expression grammar with precedence and parentheses */
expr
    : NUMBER            { $$ = $1; }
    | VAR               { $$ = sym_table[$1 - 'a']; }
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { $$ = $1 / $3; }
    | '(' expr ')'      { $$ = $2; }
    ;
%%

/* Syntax error handler function */
void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

/* Main program entry point */
int main() {
    printf("=== Scientific Calculator ===\n");
    printf("Supports variables, assignments, and expressions\n");
    yyparse();
    return 0;
}