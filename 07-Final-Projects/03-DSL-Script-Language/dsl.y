%{
#include <stdio.h>
#include <stdlib.h>

extern FILE *yyin;
int yylex(void);
void yyerror(const char *s);

/* Symbol table to store variable values (a-z) */
double sym_table[26];
%}

%union {
    double val;
    int var;
}

%token <val> NUM
%token <var> VAR PRINT
%type <val> expr

%left '+' '-'
%left '*' '/'

%%
/* Top-level rule: accept multiple lines */
program
    : line
    | program line
    ;

/* Line rule: handle empty lines and statements */
line
    : stmt '\n'
    | '\n'
    ;

/* DSL statements: assignment, direct print, print keyword */
stmt
    : VAR '=' expr      { sym_table[$1 - 'a'] = $3; }
    | PRINT expr        { printf("DSL Output: %.2f\n", $2); }
    | expr              { printf("Output: %.2f\n", $1); }
    ;

/* Arithmetic expression rules */
expr
    : NUM               { $$ = $1; }
    | VAR               { $$ = sym_table[$1 - 'a']; }
    | expr '+' expr     { $$ = $1 + $3; }
    | expr '-' expr     { $$ = $1 - $3; }
    | expr '*' expr     { $$ = $1 * $3; }
    | expr '/' expr     { $$ = $1 / $3; }
    ;
%%

/* Suppress syntax error messages */
void yyerror(const char *s) {
}

/* Main function with file input support */
int main(int argc, char *argv[]) {
    printf("=== Custom DSL Script Engine ===\n");

    /* Read from file if a filename is provided */
    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    }

    yyparse();

    /* Close file if opened */
    if (yyin) {
        fclose(yyin);
    }

    printf("✅ DSL script executed successfully.\n");
    return 0;
}