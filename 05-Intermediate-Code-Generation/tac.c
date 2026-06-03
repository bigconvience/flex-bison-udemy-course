#include "tac.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

Quad *quad_list = NULL;
static int temp_count = 0;

// Generate a new temporary variable name
char *new_temp(void) {
    char *buf = malloc(32);
    sprintf(buf, "t%d", temp_count++);
    return buf;
}

// Add a new TAC instruction to the list
void emit(OpType op, const char *a1, const char *a2, const char *res) {
    Quad *q = malloc(sizeof(Quad));
    q->op = op;
    strcpy(q->arg1, a1);
    strcpy(q->arg2, a2);
    strcpy(q->res, res);
    q->next = NULL;

    if (!quad_list)
        quad_list = q;
    else {
        Quad *p = quad_list;
        while (p->next) p = p->next;
        p->next = q;
    }
}

// Print all TAC quads
void print_tac(void) {
    Quad *p = quad_list;
    while (p) {
        switch (p->op) {
            case OP_PLUS:
                printf("%s = %s + %s\n", p->res, p->arg1, p->arg2);
                break;
            case OP_MINUS:
                printf("%s = %s - %s\n", p->res, p->arg1, p->arg2);
                break;
            case OP_MUL:
                printf("%s = %s * %s\n", p->res, p->arg1, p->arg2);
                break;
            case OP_DIV:
                printf("%s = %s / %s\n", p->res, p->arg1, p->arg2);
                break;
            case OP_ASSIGN:
                printf("%s = %s\n", p->res, p->arg1);
                break;
            default:
                break;
        }
        p = p->next;
    }
}

// Free memory used by TAC list
void free_tac(void) {
    Quad *p = quad_list;
    while (p) {
        Quad *tmp = p;
        p = p->next;
        free(tmp);
    }
    quad_list = NULL;
}