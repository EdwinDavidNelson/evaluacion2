# Backfile Compiler

Compilador para el lenguaje **Backfile** implementado con **Flex** y **Yacc/Bison** en C.  
Los archivos fuente usan la extensión `.bafle`.

---

## Compilar el compilador

```bash
make && ./backfile demo.bafle
```

Esto ejecuta automáticamente los siguientes pasos en orden:

1. `yacc -d parser.y` — genera `y.tab.c` y `y.tab.h`
2. `flex lexer.l` — genera `lex.yy.c`
3. `gcc ...` — enlaza todo y produce el ejecutable `backfile`

Para limpiar los archivos generados:

```bash
make clean
```

---

## Ejecutar un programa

```bash
./backfile archivo.bafle
```

Para ejecutar el programa de ejemplo incluido:

```bash
./backfile ../examples/demo.bafle
```

O usando el atajo del Makefile:

```bash
make run
```

---

## Sintaxis del lenguaje Backfile

### Comentarios
```
~~ Esto es un comentario de una línea
set x como bafle_int = 10;  ~~ también al final de una línea
```

### Tipos de datos
| Tipo | Descripción | Ejemplo |
|------|-------------|---------|
| `bafle_int` | Entero | `42` |
| `bafle_float` | Punto flotante | `3.14` |
| `bafle_char` | Carácter | `'A'` |
| `bafle_str` | Cadena de texto | `"Hola"` |
| `bafle_bool` | Booleano | `1` (verdadero) / `0` (falso) |

### Declaración de variables
```
set nombre como bafle_int   = 10;
set pi     como bafle_float = 3.14;
set letra  como bafle_char  = 'A';
set texto  como bafle_str   = "Hola Mundo";
set activo como bafle_bool  = 1;
```

### Expresiones aritméticas
```
set suma como bafle_int = 10 + 5;
set res  como bafle_int = (10 + 5) * 2;
set div  como bafle_int = 20 / 4;
```

### Impresión en pantalla
```
show nombre;         ~~ imprime el valor de una variable
show "Hola Mundo";  ~~ imprime un texto literal
```

### Programa completo de ejemplo
```
~~ Mi primer programa en Backfile

set edad   como bafle_int   = 21;
set nombre como bafle_str   = "Backfile";
set activo como bafle_bool  = 1;

show edad;
show nombre;
show activo;
show "Compilador Backfile OK";
```

### Salida esperada
```
21
Backfile
1
Compilador Backfile OK
--- Backfile OK ---
```

---

## Errores comunes

| Error | Causa |
|-------|-------|
| `Parse error` | Falta un `;` al final de una línea |
| `Parse error` | Tipo mal escrito (debe ser `bafle_int` no `int`) |
| `Unknown char` | Se usó un símbolo no reconocido por el lexer |
| `Cannot open file` | La ruta del archivo `.bafle` no existe |
| `make: yacc not found` | Falta instalar bison |
| `make: flex not found` | Falta instalar flex |