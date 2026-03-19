#include "symbols.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* Global symbol table (linked list) */
SymbolEntry* root_table = NULL;

SymbolEntry* create_entry(char* name) {
    SymbolEntry* node = (SymbolEntry*) malloc(sizeof(SymbolEntry));
    node->data_type    = TYPE_INT;
    node->data.i_value = 0;
    node->identifier   = strdup(name);
    node->next         = root_table;
    root_table         = node;
    return node;
}

SymbolEntry* find_entry(char* name) {
    SymbolEntry* current = root_table;
    while (current != NULL) {
        if (strcmp(current->identifier, name) == 0)
            return current;
        current = current->next;
    }
    return NULL;
}
