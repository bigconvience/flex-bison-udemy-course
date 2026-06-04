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
}

%token <str> TIME LEVEL CODE MSG

%%

/* Support multiple log lines */
log_file
    : log_line
    | log_file log_line
    ;

log_line
    : TIME LEVEL CODE MSG
    {
        printf("========================================\n");
        printf("Time:    %s\n", $1);
        printf("Level:   %s\n", $2);
        printf("Code:    %s\n", $3);
        printf("Message: %s\n", $4);

        free($1);
        free($2);
        free($3);
        free($4);
    }
    ;

%%

void yyerror(const char *s) {
    // Do not print error
}

int main(int argc, char *argv[]) {
    printf("=== Industrial Log Parser ===\n\n");

    if (argc >= 2) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    }

    yyparse();

    if (yyin)
        fclose(yyin);

    printf("\n✅ All logs parsed successfully.\n");
    return 0;
}