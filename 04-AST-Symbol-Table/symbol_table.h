/*
 * @Author: bigconvience jbp.130@163.com
 * @Date: 2026-06-01 13:20:38
 * @LastEditors: bigconvience jbp.130@163.com
 * @LastEditTime: 2026-06-01 13:20:45
 * @FilePath: /flex-bison-udemy-course/04-AST-Symbol-Table/symbol_table.h
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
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