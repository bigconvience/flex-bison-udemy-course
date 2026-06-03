%{
#include <stdio.h>
#include <stdlib.h>
#include "ast_node.h"
#include "tac.h"
#include "symbol_table.h"
#include "target_gen.h"

void yyerror(const char *s);
extern int yylex(void);
%}

%code requires {
    #include "ast_node.h"
}

%union {
    double dval;
    ASTNode *node;
    char id[32];
}

%token <dval> NUMBER
%token <id> ID

%left '+' '-'
%left '*' '/'

%type <node> expr stmt

%%
start
    : start stmt
    |
    ;

stmt
    : ID '=' expr '\n' {
        char *res = gen_tac($3);
        emit(OP_ASSIGN, res, "", $1);

        printf("\n=== Generated TAC ===\n");
        print_tac();
        generate_target_code(tac_list);

        free(res);
        free_ast($3);
        free_tac();
    }
    | expr '\n' {
        char *res = gen_tac($1);
        printf("\n=== Generated TAC ===\n");
        print_tac();
        generate_target_code(tac_list);

        free(res);
        free_ast($1);
        free_tac();
    }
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
    printf("=== Chapter 6: Target Code Generator ===\n");
    yyparse();
    return 0;
}