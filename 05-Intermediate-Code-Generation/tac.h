#ifndef TAC_H
#define TAC_H

// Three-address code operation types
typedef enum {
    OP_PLUS,
    OP_MINUS,
    OP_MUL,
    OP_DIV,
    OP_ASSIGN
} OpType;

// Quadruple (quad) structure for TAC
typedef struct Quad {
    OpType op;
    char arg1[32];
    char arg2[32];
    char res[32];
    struct Quad *next;
} Quad;

extern Quad *quad_list;

// Create a new temporary variable (t0, t1, ...)
char *new_temp(void);
// Emit a TAC instruction
void emit(OpType op, const char *a1, const char *a2, const char *res);
// Print all generated TAC
void print_tac(void);
// Free TAC list memory
void free_tac(void);

#endif