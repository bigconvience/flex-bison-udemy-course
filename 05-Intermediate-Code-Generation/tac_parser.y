%{
#include <stdio.h>
#include "ast_node.h"
#include "tac.h"
#include "symbol_table.h"

void yyerror(const char *s);
extern int yylex(void);
char *gen_tac(ASTNode *node);
%}

// Ensure ASTNode is defined before token types (Bison 3.x standard)
%code requires {
    #include "ast_node.h"
}

// Semantic value union: holds numbers, IDs, and AST nodes
%union {
    double dval;
    ASTNode *node;
    char id[32];
}

// Token definitions
%token <dval> NUMBER
%token <id> ID

// Operator precedence and associativity
%left '+' '-'
%left '*' '/'

// Non-terminal type definitions
%type <node> expr stmt

%%
// Start rule: process multiple statements
start
    : start stmt
    |
    ;

// Statement rules: assignment or expression
stmt
    // Assignment: ID = expr
    : ID '=' expr '\n' {
        char *res = gen_tac($3);
        emit(OP_ASSIGN, res, "", $1);
        printf("=== Generated TAC ===\n");
        print_tac();
        free(res);
        free_ast($3);
        free_tac();
    }
    // Expression statement
    | expr '\n' {
        char *res = gen_tac($1);
        printf("=== Generated TAC ===\n");
        print_tac();
        free(res);
        free_ast($1);
        free_tac();
    }
    ;

// Expression rules (build AST)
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

// Syntax error handler
void yyerror(const char *s) {
    fprintf(stderr, "Syntax Error: %s\n", s);
}

// Main entry
int main() {
    sym_init();
    printf("=== TAC Generator Interpreter ===\n");
    yyparse();
    return 0;
}