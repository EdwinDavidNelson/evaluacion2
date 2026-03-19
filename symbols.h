#ifndef SYMBOLS_H
#define SYMBOLS_H

typedef enum {
    TYPE_INT,
    TYPE_FLOAT,
    TYPE_CHAR,
    TYPE_STRING,
    TYPE_BOOL
} DataType;

typedef struct SymbolEntry {
    DataType data_type;
    char* identifier;
    union {
        int    i_value;
        int    b_value;
        double f_value;
        char   c_value;
        char*  s_value;
    } data;
    struct SymbolEntry* next;
} SymbolEntry;

SymbolEntry* create_entry(char* name);
SymbolEntry* find_entry(char* name);

#endif /* SYMBOLS_H */
