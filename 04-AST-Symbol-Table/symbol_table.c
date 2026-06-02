/*
 * @Author: bigconvience jbp.130@163.com
 * @Date: 2026-06-01 13:20:51
 * @LastEditors: bigconvience jbp.130@163.com
 * @LastEditTime: 2026-06-01 13:20:55
 * @FilePath: /flex-bison-udemy-course/04-AST-Symbol-Table/symbol_table.c
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
#include "symbol_table.h"
#include <string.h>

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
    return 0;
}