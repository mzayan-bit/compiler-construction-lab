%{
#include <cstdio>
#include "ast.h"

int yylex(void);
extern FILE* yyin;
void yyerror(const char* text);
ast::stmt* root = NULL;
%}

%union {
    int value;
    std::string* name;
    ast::expr* pe;
    ast::stmt* ps;
}

%token T_IF T_WHILE T_DO
%token <name> T_ID
%token <value> NUM
%type <pe> expr
%type <ps> seq stmt
%left '+' '-'
%left '*' '/'

%%
program: seq { root = $1; };

seq:
      seq stmt { $$ = new ast::seq($1, $2); }
    | /* empty */ { $$ = NULL; }
    ;

stmt:
      T_ID '=' expr ';' {
          ast::id* p = new ast::id(*$1);
          delete $1;
          $$ = new ast::eval(new ast::assign(p, $3));
      }
    | T_IF '(' expr ')' stmt {
          $$ = new ast::if_stmt($3, $5);
      }
    | T_WHILE '(' expr ')' stmt {
          $$ = new ast::while_stmt($3, $5);
      }
    | T_DO stmt T_WHILE '(' expr ')' ';' {
          $$ = new ast::do_stmt($5, $2);
      }
    | '{' seq '}' { $$ = $2; }
    ;

expr:
      expr '+' expr { $$ = new ast::op("+", $1, $3); }
    | expr '-' expr { $$ = new ast::op("-", $1, $3); }
    | expr '*' expr { $$ = new ast::op("*", $1, $3); }
    | expr '/' expr { $$ = new ast::op("/", $1, $3); }
    | '(' expr ')'  { $$ = $2; }
    | NUM          { $$ = new ast::num($1); }
    | T_ID         { $$ = new ast::id(*$1); delete $1; }
    ;
%%

void yyerror(const char* text) {
    fprintf(stderr, "%s\n", text);
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        fprintf(stderr, "use: %s file\n", argv[0]);
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        fprintf(stderr, "file not found\n");
        return 1;
    }
    int result = yyparse();
    // generate code only after a valid parse
    if (result == 0 && root != NULL)
        root->gen();
    fclose(yyin);
    return result;
}
