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
"~~"[^\n]*             { /* comment */ }

bafle_int              { return BAFLE_INT_TYPE; }
bafle_float            { return BAFLE_FLOAT_TYPE; }
bafle_char             { return BAFLE_CHAR_TYPE; }
bafle_str              { return BAFLE_STR_TYPE; }
bafle_bool             { return BAFLE_BOOL_TYPE; }
set                    { return SET; }
como                   { return COMO; }
show                   { return SHOW; }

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

"1"                    { yylval.b_val = 1; return BOOL_LITERAL; }
"0"                    { yylval.b_val = 0; return BOOL_LITERAL; }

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
