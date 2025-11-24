%{
#include "par.tab.h"
extern int yylex();
%}

%%
"(" { return LPAREN; }
")" { return RPAREN; }
"," { return COMMA; }
"a" { return ID; }
[ \t\n] ; // Ignore whitespace
. { printf("Invalid character: %s\n", yytext); return -1; }
%%

int yywrap(void) { return 1; }