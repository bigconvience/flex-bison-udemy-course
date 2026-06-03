#ifndef AST_NODE_H
#define AST_NODE_H

// Forward declaration of AST node structure
typedef struct ASTNode ASTNode;

// Node type enumeration: number, identifier, operator
typedef enum {
    NUM_NODE,
    ID_NODE,
    OP_NODE
} NodeType;

// Abstract Syntax Tree node structure
struct ASTNode {
    NodeType type;
    double num_val;          // Used if type is NUM_NODE
    char id_name[32];        // Used if type is ID_NODE
    int op;                  // Operator: '+', '-', '*', '/'
    ASTNode *left;           // Left child
    ASTNode *right;          // Right child
};

// Create a new NUM node
ASTNode *new_num_node(double val);
// Create a new ID node
ASTNode *new_id_node(const char *name);
// Create a new OP node
ASTNode *new_op_node(int op, ASTNode *l, ASTNode *r);
// Evaluate the AST
double eval_ast(ASTNode *node);
// Free memory of AST
void free_ast(ASTNode *node);
// Generate three-address code from AST
char *gen_tac(ASTNode *node);
#endif