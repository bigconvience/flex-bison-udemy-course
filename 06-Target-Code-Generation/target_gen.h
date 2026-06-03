#ifndef TARGET_GEN_H
#define TARGET_GEN_H

#include "tac.h"

// Generate x86 assembly code from TAC
void generate_target_code(Quad *tac_list);

// Print assembly header and footer
void print_asm_prologue();
void print_asm_epilogue();

#endif