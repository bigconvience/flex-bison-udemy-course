#include "symbol_table.h"
#include <string.h>
#include <stdio.h>

#define SYM_MAX 128

// Symbol table entry structure
typedef struct {
    char name[32];
    double value;
    int used;
} Symbol;

static Symbol sym_table[SYM_MAX];

// Initialize all entries to unused
void sym_init(void) {
    for (int i = 0; i < SYM_MAX; i++)
        sym_table[i].used = 0;
}

// Insert a variable into symbol table
void sym_insert(const char *name, double value) {
    // Update if exists
    for (int i = 0; i < SYM_MAX; i++) {
        if (sym_table[i].used && strcmp(sym_table[i].name, name) == 0) {
            sym_table[i].value = value;
            return;
        }
    }
    // Add new entry
    for (int i = 0; i < SYM_MAX; i++) {
        if (!sym_table[i].used) {
            strncpy(sym_table[i].name, name, 31);
            sym_table[i].name[31] = 0;
            sym_table[i].value = value;
            sym_table[i].used = 1;
            return;
        }
    }
    fprintf(stderr, "Symbol table full\n");
}

// Look up a variable
double sym_lookup(const char *name) {
    for (int i = 0; i < SYM_MAX; i++) {
        if (sym_table[i].used && strcmp(sym_table[i].name, name) == 0) {
            return sym_table[i].value;
        }
    }
    fprintf(stderr, "Warning: Undefined variable '%s'\n", name);
    return 0.0;
}