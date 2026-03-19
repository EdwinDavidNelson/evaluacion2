#ifndef PARSER_HELPER_H
#define PARSER_HELPER_H

#include "symbols.h"

void assign_numeric_value(SymbolEntry* entry, DataType data_type, double value);
void assign_string_value(SymbolEntry* entry, DataType data_type, char* value);

#endif /* PARSER_HELPER_H */
