#ifndef AST_NODE_H
#define AST_NODE_H

// Define node types
typedef enum {
    NUM_NODE,
    ID_NODE,
    OP_NODE,
    ASSIGN_NODE
} NodeType;

// Forward declaration
typedef struct ASTNode ASTNode;

// Binary operation node structure
struct ASTNode {
    NodeType type;
    double num_val;
    char id_name[32];
    int op;
    ASTNode *left;
    ASTNode *right;
};

// Function prototypes
ASTNode *new_num_node(double val);
ASTNode *new_id_node(const char *name);
ASTNode *new_op_node(int op, ASTNode *l, ASTNode *r);
double eval_ast(ASTNode *node);
void free_ast(ASTNode *node);

#endif