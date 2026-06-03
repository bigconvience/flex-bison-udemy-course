#include "ast_node.h"
#include "tac.h"
#include <string.h>
#include <stdio.h>
#include <stdlib.h>

// Convert AST to Three-Address Code
// Returns the name of the result variable (temp or literal)
char *gen_tac(ASTNode *node) {
    if (!node) return NULL;

    switch (node->type) {
        // Numeric literal: return string representation
        case NUM_NODE: {
            char *buf = malloc(32);
            sprintf(buf, "%.2f", node->num_val);
            return buf;
        }
        // Identifier: return variable name
        case ID_NODE:
            return strdup(node->id_name);
        // Operator node: generate TAC for left and right children
        case OP_NODE: {
            // ---------------- CONSTANT FOLDING ----------------
            // Optimization: compute constant values at compile time
            if (node->left->type == NUM_NODE && node->right->type == NUM_NODE) {
                double v1 = node->left->num_val;
                double v2 = node->right->num_val;
                double res;
                switch (node->op) {
                    case '+': res = v1 + v2; break;
                    case '-': res = v1 - v2; break;
                    case '*': res = v1 * v2; break;
                    case '/': res = v1 / v2; break;
                    default: res = 0;
                }
                char *buf = malloc(32);
                sprintf(buf, "%.2f", res);
                return buf;
            }

            // Generate TAC for left and right subexpressions
            char *l = gen_tac(node->left);
            char *r = gen_tac(node->right);
            char *t = new_temp();
            OpType opt;

            // Map AST operator to TAC operator
            switch (node->op) {
                case '+': opt = OP_PLUS; break;
                case '-': opt = OP_MINUS; break;
                case '*': opt = OP_MUL; break;
                case '/': opt = OP_DIV; break;
                default:
                    free(l); free(r); free(t);
                    return NULL;
            }

            // Emit TAC instruction: t = l op r
            emit(opt, l, r, t);
            free(l);
            free(r);
            return t;
        }
        default:
            return NULL;
    }
}