#include "ast_node.h"
#include <stdlib.h>
#include <string.h>

// Create numeric leaf node
ASTNode *new_num_node(double val) {
    ASTNode *node = (ASTNode *)malloc(sizeof(ASTNode));
    node->type = NUM_NODE;
    node->num_val = val;
    node->left = node->right = NULL;
    return node;
}

// Create identifier leaf node
ASTNode *new_id_node(const char *name) {
    ASTNode *node = (ASTNode *)malloc(sizeof(ASTNode));
    node->type = ID_NODE;
    strcpy(node->id_name, name);
    node->left = node->right = NULL;
    return node;
}

// Create binary operator internal node
ASTNode *new_op_node(int op, ASTNode *l, ASTNode *r) {
    ASTNode *node = (ASTNode *)malloc(sizeof(ASTNode));
    node->type = OP_NODE;
    node->op = op;
    node->left = l;
    node->right = r;
    return node;
}

// Recursively evaluate AST value
double eval_ast(ASTNode *node) {
    if (!node) return 0;
    switch (node->type) {
        case NUM_NODE:
            return node->num_val;
        case OP_NODE: {
            double l_val = eval_ast(node->left);
            double r_val = eval_ast(node->right);
            switch (node->op) {
                case '+': return l_val + r_val;
                case '-': return l_val - r_val;
                case '*': return l_val * r_val;
                case '/': return l_val / r_val;
                default: return 0;
            }
        }
        default: return 0;
    }
}

// Recursively free AST memory
void free_ast(ASTNode *node) {
    if (!node) return;
    free_ast(node->left);
    free_ast(node->right);
    free(node);
}