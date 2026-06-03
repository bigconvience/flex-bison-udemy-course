#include "tac.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

Quad *tac_list = NULL;
static int temp_var_count = 0;

// Generate a new temporary variable name
char *new_temp(void) {
    char *buf = malloc(32);
    snprintf(buf, 32, "t%d", temp_var_count++);
    return buf;
}

// Add a TAC instruction to the list
void emit(OpType op, const char *arg1, const char *arg2, const char *result) {
    Quad *new_quad = malloc(sizeof(Quad));
    new_quad->op = op;
    strcpy(new_quad->arg1, arg1);
    strcpy(new_quad->arg2, arg2);
    strcpy(new_quad->result, result);
    new_quad->next = NULL;

    if (!tac_list) {
        tac_list = new_quad;
    } else {
        Quad *p = tac_list;
        while (p->next) p = p->next;
        p->next = new_quad;
    }
}

// Print formatted TAC code
void print_tac(void) {
    Quad *p = tac_list;
    while (p) {
        switch (p->op) {
            case OP_PLUS:    printf("%s = %s + %s\n", p->result, p->arg1, p->arg2); break;
            case OP_MINUS:   printf("%s = %s - %s\n", p->result, p->arg1, p->arg2); break;
            case OP_MUL:     printf("%s = %s * %s\n", p->result, p->arg1, p->arg2); break;
            case OP_DIV:     printf("%s = %s / %s\n", p->result, p->arg1, p->arg2); break;
            case OP_ASSIGN:  printf("%s = %s\n", p->result, p->arg1); break;
            default: break;
        }
        p = p->next;
    }
}

// Free all TAC nodes
void free_tac(void) {
    Quad *p = tac_list;
    while (p) {
        Quad *tmp = p;
        p = p->next;
        free(tmp);
    }
    tac_list = NULL;
}