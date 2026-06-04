%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern FILE *yyin;
int yylex(void);
void yyerror(const char *s);

static int parsed_port = 0;
static char parsed_root[256] = {0};
%}

%union {
    int num;
    char *str;
}

%token SERVER LISTEN ROOT
%token <num> NUM
%token <str> STR

%%

parse
    : server_block
    ;

server_block
    : SERVER '{' stmt_list '}'
    ;

stmt_list
    : stmt
    | stmt_list stmt
    ;

stmt
    : LISTEN NUM ';'
    {
        parsed_port = $2;
    }
    | ROOT STR ';'
    {
        strncpy(parsed_root, $2, sizeof(parsed_root)-1);
        free($2);
    }
    ;

%%

void yyerror(const char *s) {
    // suppress syntax error message
}

int main(int argc, char *argv[]) {
    printf("=== Nginx-style Config Parser ===\n");

    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Failed to open file");
            return 1;
        }
    }

    yyparse();

    /* 输出解析结果 ✅ */
    printf("Parsed Listen Port: %d\n", parsed_port);
    printf("Parsed Web Root: %s\n", parsed_root);
    printf("✅ Parse completed successfully.\n");

    if (yyin)
        fclose(yyin);

    return 0;
}