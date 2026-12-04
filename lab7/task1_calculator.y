%{
#include <stdio.h>
#include <math.h>

int yylex(void);
extern FILE* yyin;
void yyerror(const char* text);
%}

%union {
    double value;
}

%token <value> NUM
%type <value> expr

%left '+' '-'
%left '*' '/'
%right '^'

%%
exprlist:
      exprlist expr '\n' { printf("result: %f\n", $2); }
    | /* empty */
    ;

expr:
      expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr {
          if ($3 == 0) {
              yyerror("division by zero");
              YYABORT;
          }
          $$ = $1 / $3;
      }
    | expr '^' expr { $$ = pow($1, $3); }
    | '(' expr ')'  { $$ = $2; }
    | NUM           { $$ = $1; }
    ;
%%

void yyerror(const char* text) {
    fprintf(stderr, "%s\n", text);
}

int main(int argc, char* argv[]) {
    if (argc > 2) {
        fprintf(stderr, "use: %s [file]\n", argv[0]);
        return 1;
    }
    if (argc == 2) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {
            fprintf(stderr, "file not found\n");
            return 1;
        }
    }

    // run the parser
    int result = yyparse();
    if (argc == 2)
        fclose(yyin);
    return result;
}
