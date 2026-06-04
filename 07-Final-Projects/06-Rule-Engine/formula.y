%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>

extern FILE *yyin;
int yylex(void);
void yyerror(const char *s);

double sym_table[26] = {0};
%}

%union {
    double val;
    int var;
}

%token <val> NUM
%token <var> VAR MAX MIN ABS
%type <val> expr

%left '+' '-'
%left '*' '/'

%%

start
    : stmt
    | start stmt
    ;

stmt
    : VAR '=' expr  { sym_table[$1 - 'a'] = $3; }
    | expr          { printf("Result = %.2f\n", $1); }
    ;

expr
    : NUM               { $$ = $1; }
    | VAR               { $$ = sym_table[$1 - 'a']; }
    | '-' expr          { $$ = -$2; }
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { $$ = $1 / $3; }
    | '(' expr ')'      { $$ = $2; }
    | MAX '(' expr ',' expr ')' { $$ = $3 > $5 ? $3 : $5; }
    | MIN '(' expr ',' expr ')' { $$ = $3 < $5 ? $3 : $5; }
    | ABS '(' expr ')'           { $$ = fabs($3); }
    ;

%%

void yyerror(const char *s) {}

int main(int argc, char *argv[]) {
    printf("=== Low-Code Rule Engine ===\n\n");

    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) { perror("file"); return 1; }
    }

    yyparse();

    printf("\n✅ Done.\n");
    return 0;
}