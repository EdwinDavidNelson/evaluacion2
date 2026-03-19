# ─── NovaLang Compiler Makefile ───────────────────────────────────────────────
TARGET   = backfile

LEX_SRC  = lexer.l
YAC_SRC  = parser.y
SYM_SRC  = symbols.c
HELP_SRC = parser_helper.c

LEX_OUT  = lex.yy.c
YAC_OUT  = y.tab.c
YAC_HDR  = y.tab.h

CC       = gcc
LEX      = flex
YAC      = yacc -d
CFLAGS   = -Wall -Wno-unused-function

# ── Default target ─────────────────────────────────────────────────────────────
$(TARGET): $(YAC_OUT) $(LEX_OUT) $(SYM_SRC) $(HELP_SRC)
	$(CC) $(CFLAGS) $(YAC_OUT) $(LEX_OUT) $(SYM_SRC) $(HELP_SRC) -o $(TARGET)

# ── Generate lexer C code (needs the header from yacc) ────────────────────────
$(LEX_OUT): $(LEX_SRC) $(YAC_HDR)
	$(LEX) $(LEX_SRC)

# ── Generate parser C code + header ───────────────────────────────────────────
$(YAC_OUT) $(YAC_HDR): $(YAC_SRC)
	$(YAC) $(YAC_SRC)

# ── Helpers ───────────────────────────────────────────────────────────────────
run: $(TARGET)
	./$(TARGET) ../examples/demo.bafle

clean:
	rm -f $(TARGET) $(LEX_OUT) $(YAC_OUT) $(YAC_HDR)
