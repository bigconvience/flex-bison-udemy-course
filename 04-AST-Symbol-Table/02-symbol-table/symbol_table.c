#include "symbol_table.h"
#include <string.h>
#include <stdio.h>
Symbol sym_table[SYM_MAX];

void sym_init(void) {
    for (int i = 0; i < SYM_MAX; i++)
        sym_table[i].used = 0;
}

int sym_insert(const char *name, double val) {
    for (int i = 0; i < SYM_MAX; i++) {
        if (!sym_table[i].used) {
            strcpy(sym_table[i].name, name);
            sym_table[i].val = val;
            sym_table[i].used = 1;
            return 1;
        }
        if (strcmp(sym_table[i].name, name) == 0) {
            sym_table[i].val = val;
            return 1;
        }
    }
    return 0;
}

double sym_lookup(const char *name) {
    for (int i = 0; i < SYM_MAX; i++) {
        if (sym_table[i].used && strcmp(sym_table[i].name, name) == 0)
            return sym_table[i].val;
    }
    fprintf(stderr, "Variable not found: %s\n", name);
    return 0;
}