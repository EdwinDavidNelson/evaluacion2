#include "parser_helper.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void assign_numeric_value(SymbolEntry* entry, DataType data_type, double value) {
    switch (data_type) {
        case TYPE_INT:    entry->data.i_value = (int)    value; break;
        case TYPE_FLOAT:  entry->data.f_value = (double) value; break;
        case TYPE_CHAR:   entry->data.c_value = (char)   value; break;
        case TYPE_BOOL:   entry->data.b_value = (int)    value; break;
        case TYPE_STRING:
            fprintf(stderr, "TYPE ERROR: Cannot assign numeric value to bafle_str\n");
            break;
    }
}

void assign_string_value(SymbolEntry* entry, DataType data_type, char* value) {
    if (data_type == TYPE_STRING) {
        if (entry->data.s_value) free(entry->data.s_value);
        entry->data.s_value = strdup(value);
        free(value);
    } else {
        fprintf(stderr, "TYPE ERROR: Cannot assign string to non-string variable\n");
        free(value);
    }
}
