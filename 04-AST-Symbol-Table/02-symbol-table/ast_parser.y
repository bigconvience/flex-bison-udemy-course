%{
#include <stdio.h>
#include "ast_node.h"
#include "symbol_table.h"
void yyerror(const char *s);
extern int yylex(void);
%}

%code requires {
    #include "ast_node.h"
}

// Define semantic value union
%union {
    double dval;
    ASTNode *node;
    char id[32];
}

%token <dval> NUMBER
%token <id> ID

%left '+' '-'
%left '*' '/'
%token '='

%type <node> expr

%%
// Top‑level rule: parse one expression and evaluate
start
    : start stmt
    |
    ;

stmt
    : ID '=' expr '\n' {
        sym_insert($1, eval_ast($3));
        printf("Variable %s assigned\n", $1);
        free_ast($3);
    }
    | expr '\n' {
        double res = eval_ast($1);
        printf("Result = %.2f\n", res);
        free_ast($1);
    }
    | error '\n' { printf("Statement error, skip\n"); }
    | '\n' { /* ignore empty lines */ }
    ;

expr
    : NUMBER                { $$ = new_num_node($1); }
    | ID                    { $$ = new_id_node($1); }
    | expr '+' expr         { $$ = new_op_node('+', $1, $3); }
    | expr '-' expr         { $$ = new_op_node('-', $1, $3); }
    | expr '*' expr         { $$ = new_op_node('*', $1, $3); }
    | expr '/' expr         { $$ = new_op_node('/', $1, $3); }
    | '(' expr ')'          { $$ = $2; }
    ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

int main() {
    sym_init();
    printf("=== Variable Support Interpreter ===\n");
    printf("Enter expressions (e.g., a=1, a+2*3):\n");
    yyparse();
    return 0;
}