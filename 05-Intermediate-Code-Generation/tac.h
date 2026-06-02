#ifndef TAC_H
#define TAC_H

typedef enum {
    OP_PLUS,
    OP_MINUS,
    OP_MUL,
    OP_DIV,
    OP_ASSIGN
} OpType;

typedef struct Quad {
    OpType op;
    char arg1[32];
    char arg2[32];
    char res[32];
    struct Quad *next;
} Quad;

extern Quad *quad_list;

char *new_temp(void);
void emit(OpType op, const char *a1, const char *a2, const char *res);
void print_tac(void);
void free_tac(void);

#endif