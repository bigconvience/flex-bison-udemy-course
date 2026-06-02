#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

#define SYM_MAX 128

typedef struct {
    char name[32];
    double val;
    int used;
} Symbol;

extern Symbol sym_table[SYM_MAX];

void sym_init(void);
int sym_insert(const char *name, double val);
double sym_lookup(const char *name);

#endif