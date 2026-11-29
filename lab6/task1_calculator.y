%{
#include <cstdio>
#include <iostream>
using namespace std;

int yylex(void);
extern FILE* yyin;
void yyerror(const char* text);
%}

%union {
    double value;
}

%token <value> NUM
%type <value> expr term factor

%%
exprlist:
      exprlist expr ';' { printf("%f\n", $2); }
    | /* empty */
    ;

expr:
      term             { $$ = $1; }
    | expr '+' term    { $$ = $1 + $3; }
    | expr '-' term    { $$ = $1 - $3; }
    ;

term:
      factor           { $$ = $1; }
    | term '*' factor  { $$ = $1 * $3; }
    | term '/' factor  {
          if ($3 == 0) {
              yyerror("division by zero");
              YYABORT;
          }
          $$ = $1 / $3;
      }
    ;

factor:
      NUM              { $$ = $1; }
    | '(' expr ')'     { $$ = $2; }
    ;
%%

void yyerror(const char* text) {
    cerr << text << "\n";
}

int main(int argc, char* argv[]) {
    if (argc > 2) {
        cerr << "use: " << argv[0] << " [file]\n";
        return 1;
    }
    if (argc == 2) {
        yyin = fopen(argv[1], "r");
        if (yyin == NULL) {
            cerr << "file not found\n";
            return 1;
        }
    }

    // run the generated parser
    int result = yyparse();
    if (argc == 2)
        fclose(yyin);
    return result;
}
