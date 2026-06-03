#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

// Initialize symbol table
void sym_init(void);
// Insert or update variable
void sym_insert(const char *name, double value);
// Look up variable value
double sym_lookup(const char *name);

#endif