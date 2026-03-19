%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "symbols.h"
#include "parser_helper.h"

int  yylex(void);
void yyerror(const char* s);
extern FILE* yyin;
%}

/* ── Value types inside the union ── */
%union {
    int          i_val;
    int          b_val;
    double       f_val;
    char         c_val;
    char*        s_val;
    int          type_enum;
    double       n_val;      /* generic numeric for expressions */
    struct SymbolEntry* entry;
}

/* ── Tokens without a value ── */
%token LET SHOW
%token NOVA_INT_TYPE NOVA_FLOAT_TYPE NOVA_CHAR_TYPE NOVA_STR_TYPE NOVA_BOOL_TYPE
%token COLON SEMICOLON ASSIGN LPARENT RPARENT
%token PLUS SUB MUL DIV

/* ── Tokens with a value ── */
%token <entry>  IDENTIFIER
%token <i_val>  INT_LITERAL
%token <f_val>  FLOAT_LITERAL
%token <c_val>  CHAR_LITERAL
%token <b_val>  BOOL_LITERAL
%token <s_val>  STRING_LITERAL

/* ── Operator precedence (lowest → highest) ── */
%left  PLUS SUB
%left  MUL  DIV

/* ── Non-terminal types ── */
%type <type_enum> data_type
%type <n_val>     expression

%%

/* ─────────────────────────── Grammar ─────────────────────────── */

program
    : program statement
    | /* empty */
    ;

statement
    : declaration  SEMICOLON
    | show_stmt    SEMICOLON
    ;

/* ── Type keywords ── */
data_type
    : NOVA_INT_TYPE   { $$ = TYPE_INT;    }
    | NOVA_FLOAT_TYPE { $$ = TYPE_FLOAT;  }
    | NOVA_CHAR_TYPE  { $$ = TYPE_CHAR;   }
    | NOVA_STR_TYPE   { $$ = TYPE_STRING; }
    | NOVA_BOOL_TYPE  { $$ = TYPE_BOOL;   }
    ;

/* ── Arithmetic / numeric expressions ── */
expression
    : INT_LITERAL                      { $$ = (double)$1; }
    | FLOAT_LITERAL                    { $$ = $1;          }
    | CHAR_LITERAL                     { $$ = (double)$1;  }
    | BOOL_LITERAL                     { $$ = (double)$1;  }
    | IDENTIFIER {
        switch ($1->data_type) {
            case TYPE_INT:   $$ = $1->data.i_value; break;
            case TYPE_FLOAT: $$ = $1->data.f_value; break;
            case TYPE_CHAR:  $$ = (double)$1->data.c_value; break;
            case TYPE_BOOL:  $$ = $1->data.b_value; break;
            default:
                fprintf(stderr, "TYPE ERROR: Cannot use string in numeric expression\n");
                $$ = 0;
        }
    }
    | expression PLUS expression       { $$ = $1 + $3; }
    | expression SUB  expression       { $$ = $1 - $3; }
    | expression MUL  expression       { $$ = $1 * $3; }
    | expression DIV  expression       { $$ = $1 / $3; }
    | LPARENT expression RPARENT       { $$ = $2;       }
    ;

/* ── Variable declaration:  let name : nova_type = value ; ── */
declaration
    /* Numeric / bool / char initializer */
    : LET IDENTIFIER COLON data_type ASSIGN expression {
        $2->data_type = (DataType)$4;
        assign_numeric_value($2, (DataType)$4, $6);
    }
    /* String initializer */
    | LET IDENTIFIER COLON data_type ASSIGN STRING_LITERAL {
        $2->data_type = (DataType)$4;
        assign_string_value($2, (DataType)$4, $6);
    }
    ;

/* ── show statement: show varname ;   OR   show "literal" ; ── */
show_stmt
    : SHOW IDENTIFIER {
        switch ($2->data_type) {
            case TYPE_INT:    printf("%d\n",    $2->data.i_value); break;
            case TYPE_FLOAT:  printf("%g\n",    $2->data.f_value); break;
            case TYPE_CHAR:   printf("%c\n",    $2->data.c_value); break;
            case TYPE_BOOL:   printf("%s\n",    $2->data.b_value ? "yes" : "no"); break;
            case TYPE_STRING: printf("%s\n",    $2->data.s_value); break;
        }
    }
    | SHOW STRING_LITERAL {
        printf("%s\n", $2);
        free($2);
    }
    ;

%%

/* ── Error handler ── */
void yyerror(const char* s) {
    fprintf(stderr, "Parse error: %s\n", s);
}

/* ── Entry point ── */
int main(int argc, char** argv) {
    if (argc > 1) {
        FILE* f = fopen(argv[1], "r");
        if (!f) {
            fprintf(stderr, "Cannot open file: %s\n", argv[1]);
            return 1;
        }
        yyin = f;
    }

    int result = yyparse();
    if (result == 0)
        printf("--- Parse successful ---\n");

    return result;
}
