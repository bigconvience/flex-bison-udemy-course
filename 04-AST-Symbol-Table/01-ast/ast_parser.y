%{
#include <stdio.h>
#include "ast_node.h"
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

%type <node> expr

%%
// TOP rule: accept MANY lines
start
    : start line    // keep reading more lines
    |               // empty input is okay
    ;

// line rule: parse one expression and evaluate
// One line = one expression
line
    : expr '\n' {
        double res = eval_ast($1);
        printf("AST Evaluation Result = %.2f\n", res);
        free_ast($1);
    }
    | error '\n' {   // add error recovery
        printf("Invalid expression. Try again.\n");
        yyerrok;    // reset parser
    }
    ;

// Expression rules that build AST nodes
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
    printf("=== AST Expression Evaluator ===\n");
    yyparse();
    return 0;
}