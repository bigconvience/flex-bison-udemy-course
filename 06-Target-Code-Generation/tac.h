#ifndef TAC_H
#define TAC_H

// TAC operation types
typedef enum {
    OP_PLUS,
    OP_MINUS,
    OP_MUL,
    OP_DIV,
    OP_ASSIGN
} OpType;

// TAC Quadruple structure (result = arg1 op arg2)
typedef struct Quad {
    OpType op;
    char arg1[32];
    char arg2[32];
    char result[32];
    struct Quad *next;
} Quad;

extern Quad *tac_list;

// Create new temporary variable (t0, t1, t2...)
char *new_temp(void);

// Emit a new TAC instruction
void emit(OpType op, const char *arg1, const char *arg2, const char *result);

// Print all TAC instructions
void print_tac(void);

// Free TAC list memory
void free_tac(void);

#endif