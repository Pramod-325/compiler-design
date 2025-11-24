%{
#include <stdio.h>

int line_count = 0;
int word_count = 0;
%}

%%
\n          { line_count++; }
[ \t]+      { /* ignore multiple spaces/tabs between words */ }
[a-zA-Z0-9]+ { word_count++; }
.           { /* ignore other characters */ }
%%

int yywrap() {
    return 1;
}

int main(int argc, char *argv[]) {
    // Optional: open a file for input
    // if (argc > 1) {
    //     yyin = fopen(argv[1], "r");
    //     if (!yyin) {
    //         perror("Error opening file");
    //         return 1;
    //     }
    // }

    printf("Enter text (Ctrl+D to end input):\n");
    yylex();

    printf("\n--- Counts ---\n");
    printf("Lines: %d\n", line_count);
    printf("Words: %d\n", word_count);

    // Optional: close the file
    // if (argc > 1) {
    //     fclose(yyin);
    // }

    return 0;
}
