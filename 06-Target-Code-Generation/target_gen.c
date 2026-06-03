#include "target_gen.h"
#include <stdio.h>
#include <string.h>

// ---------------- CHAPTER 6: TARGET CODE GENERATION ----------------
// Converts Three-Address Code to x86 Assembly (AT&T syntax)

// Print assembly entry point (GCC Linux style)
void print_asm_prologue() {
    printf("\n=== Generated x86 Assembly Code ===\n");
    printf(".globl main\n");
    printf("main:\n");
    printf("pushq %%rbp\n");
    printf("movq %%rsp, %%rbp\n");
}

// Print assembly exit code
void print_asm_epilogue() {
    printf("movl $0, %%eax\n");
    printf("popq %%rbp\n");
    printf("ret\n");
    printf("====================================\n\n");
}

// Convert TAC instruction to x86 assembly
void generate_target_code(Quad *tac_list) {
    if (!tac_list) return;

    print_asm_prologue();

    Quad *curr = tac_list;
    while (curr) {
        switch (curr->op) {
            case OP_ASSIGN:
                // Move value to variable/temp: mov src, dest
                printf("movsd %s, %%xmm0\n", curr->arg1);
                printf("movsd %%xmm0, %s\n", curr->result);
                break;
            case OP_PLUS:
                printf("movsd %s, %%xmm0\n", curr->arg1);
                printf("addsd %s, %%xmm0\n", curr->arg2);
                printf("movsd %%xmm0, %s\n", curr->result);
                break;
            case OP_MINUS:
                printf("movsd %s, %%xmm0\n", curr->arg1);
                printf("subsd %s, %%xmm0\n", curr->arg2);
                printf("movsd %%xmm0, %s\n", curr->result);
                break;
            case OP_MUL:
                printf("movsd %s, %%xmm0\n", curr->arg1);
                printf("mulsd %s, %%xmm0\n", curr->arg2);
                printf("movsd %%xmm0, %s\n", curr->result);
                break;
            case OP_DIV:
                printf("movsd %s, %%xmm0\n", curr->arg1);
                printf("divsd %s, %%xmm0\n", curr->arg2);
                printf("movsd %%xmm0, %s\n", curr->result);
                break;
            default:
                break;
        }
        curr = curr->next;
    }
    print_asm_epilogue();
}