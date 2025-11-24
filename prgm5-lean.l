%{
#include <stdio.h>
#include <string.h>
%}

%%
"if"        { printf("Keyword: IF\n"); }
"else"      { printf("Keyword: ELSE\n"); }
"while"     { printf("Keyword: WHILE\n"); }
"for"       { printf("Keyword: FOR\n"); }
"int"       { printf("Keyword: INT\n"); }
"float"     { printf("Keyword: FLOAT\n"); }
"return"    { printf("Keyword: RETURN\n"); }

[0-9]+(\.[0-9]+)?    { printf("Number: %s\n", yytext); }
[a-zA-Z_][a-zA-Z0-9_]* { printf("Identifier: %s\n", yytext); }

"=="    { printf("Operator: ==\n"); }
"!="    { printf("Operator: !=\n"); }
"<="    { printf("Operator: <=\n"); }
">="    { printf("Operator: >=\n"); }
"<"     { printf("Operator: <\n"); }
">"     { printf("Operator: >\n"); }
"="     { printf("Operator: =\n"); }
"+"     { printf("Operator: +\n"); }
"-"     { printf("Operator: -\n"); }
"*"     { printf("Operator: *\n"); }
"/"     { printf("Operator: /\n"); }
"%"     { printf("Operator: %%\n"); }
"&&"    { printf("Operator: &&\n"); }
"||"    { printf("Operator: ||\n"); }

";"     { printf("Semicolon\n"); }
","     { printf("Comma\n"); }
"("     { printf("Left Parenthesis\n"); }
")"     { printf("Right Parenthesis\n"); }
"{"     { printf("Left Brace\n"); }
"}"     { printf("Right Brace\n"); }

[ \t\n]+       { /* skip whitespace */ }
"//".*         { /* skip single-line comment */ }
"/*"([^*]|\*+[^*/])*\*+"/"   { /* skip multi-line comment */ }

.          { printf("Unknown character: %s\n", yytext); }
%%

int main() {
    printf("Enter source code (Ctrl+D to end):\n");
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}
