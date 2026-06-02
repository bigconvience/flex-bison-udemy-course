#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

void sym_init(void);
void sym_insert(const char *name, double value);
double sym_lookup(const char *name);

#endif