%{
#include "y.tab.h"
#include "symbols.h"
#include <string.h>
%}

%option nounput
%option noinput

DIGIT   [0-9]
LETTER  [a-zA-Z_]
ID      {LETTER}({LETTER}|{DIGIT})*
WS      [ \t\r\n]+
STRING  \"(\\.|[^"\\])*\"

%%

{WS}                   { /* ignore */ }
"--"[^\n]*             { /* comment */ }

nova_int               { return NOVA_INT_TYPE; }
nova_float             { return NOVA_FLOAT_TYPE; }
nova_char              { return NOVA_CHAR_TYPE; }
nova_str               { return NOVA_STR_TYPE; }
nova_bool              { return NOVA_BOOL_TYPE; }
let                    { return LET; }
show                   { return SHOW; }
yes                    { yylval.b_val = 1; return BOOL_LITERAL; }
no                     { yylval.b_val = 0; return BOOL_LITERAL; }

":"                    { return COLON; }
"="                    { return ASSIGN; }
";"                    { return SEMICOLON; }
"("                    { return LPARENT; }
")"                    { return RPARENT; }
"+"                    { return PLUS; }
"-"                    { return SUB; }
"*"                    { return MUL; }
"/"                    { return DIV; }

{DIGIT}*\.{DIGIT}+     { yylval.f_val = atof(yytext); return FLOAT_LITERAL; }
{DIGIT}+               { yylval.i_val = atoi(yytext); return INT_LITERAL; }
\'.\' { yylval.c_val = yytext[1]; return CHAR_LITERAL; }

{STRING} {
    yylval.s_val = strndup(yytext + 1, strlen(yytext) - 2);
    return STRING_LITERAL;
}

{ID} {
    SymbolEntry* node = find_entry(yytext);
    if (node == NULL) node = create_entry(yytext);
    yylval.entry = node;
    return IDENTIFIER;
}

. { fprintf(stderr, "Unknown char: %s\n", yytext); }

%%

int yywrap() { return 1; }
