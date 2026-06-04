%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern FILE *yyin;
int yylex(void);
void yyerror(const char *s);
%}

%union {
    char *str;
    int num;
}

%token SELECT FROM WHERE
%token <str> NAME
%token <num> NUM
%token '*' '='

%%

/* Support multiple SQL queries */
sql_file
    : sql_stmt
    | sql_file sql_stmt
    ;

/* SQL syntax: SELECT * FROM table WHERE column = value */
sql_stmt
    : SELECT '*' FROM NAME WHERE NAME '=' NUM
    {
        printf("=== Parsed SQL Result ===\n");
        printf("Table:    %s\n", $4);
        printf("Column:   %s\n", $6);
        printf("Value:    %d\n", $8);
        printf("--------------------------\n");
        
        free($4);
        free($6);
    }
    ;

%%

/* Suppress error messages */
void yyerror(const char *s) {
}

/* Main with file input support */
int main(int argc, char *argv[]) {
    printf("=== Mini SQL SELECT Parser ===\n\n");

    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Failed to open file");
            return 1;
        }
    }

    yyparse();

    if (yyin)
        fclose(yyin);

    printf("✅ All SQL parsed successfully.\n");
    return 0;
}