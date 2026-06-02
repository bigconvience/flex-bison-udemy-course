#include "symbol_table.h"
#include <string.h>
#include <stdio.h>

#define SYM_MAX 128

typedef struct {
    char name[32];
    double value;
    int used;
} Symbol;

static Symbol sym_table[SYM_MAX];

void sym_init(void) {
    for (int i = 0; i < SYM_MAX; i++)
        sym_table[i].used = 0;
}

void sym_insert(const char *name, double value) {
    for (int i = 0; i < SYM_MAX; i++) {
        if (sym_table[i].used && strcmp(sym_table[i].name, name) == 0) {
            sym_table[i].value = value;
            return;
        }
    }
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

double sym_lookup(const char *name) {
    for (int i = 0; i < SYM_MAX; i++) {
        if (sym_table[i].used && strcmp(sym_table[i].name, name) == 0) {
            return sym_table[i].value;
        }
    }
    fprintf(stderr, "Warning: Undefined variable '%s'\n", name);
    return 0.0;
}