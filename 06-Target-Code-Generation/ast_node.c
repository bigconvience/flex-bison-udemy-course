#include "ast_node.h"
#include <stdlib.h>
#include <string.h>

// Create a numeric AST node
ASTNode *new_num_node(double val) {
    ASTNode *node = malloc(sizeof(ASTNode));
    node->type = NUM_NODE;
    node->num_val = val;
    node->left = node->right = NULL;
    return node;
}

// Create an identifier AST node
ASTNode *new_id_node(const char *name) {
    ASTNode *node = malloc(sizeof(ASTNode));
    node->type = ID_NODE;
    strncpy(node->id_name, name, 31);
    node->id_name[31] = 0;
    node->left = node->right = NULL;
    return node;
}

// Create an operator AST node
ASTNode *new_op_node(int op, ASTNode *l, ASTNode *r) {
    ASTNode *node = malloc(sizeof(ASTNode));
    node->type = OP_NODE;
    node->op = op;
    node->left = l;
    node->right = r;
    return node;
}

// Forward declaration from symbol table
double sym_lookup(const char *name);

// Evaluate the value of an AST
double eval_ast(ASTNode *node) {
    if (!node) return 0.0;

    switch (node->type) {
        case NUM_NODE:
            return node->num_val;
        case ID_NODE:
            return sym_lookup(node->id_name);
        case OP_NODE: {
            double l = eval_ast(node->left);
            double r = eval_ast(node->right);
            switch (node->op) {
                case '+': return l + r;
                case '-': return l - r;
                case '*': return l * r;
                case '/': return l / r;
                default: return 0.0;
            }
        }
        default:
            return 0.0;
    }
}

// Recursively free all nodes in AST
void free_ast(ASTNode *node) {
    if (!node) return;
    free_ast(node->left);
    free_ast(node->right);
    free(node);
}