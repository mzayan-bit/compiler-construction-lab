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
    ast::boolean_expr* be;
    ast::stmt* ps;
}

%token T_IF T_AND T_OR
%token <name> T_ID T_RELOP
%token <value> NUM
%type <pe> expr
%type <be> boolean
%type <ps> seq stmt
%left T_OR
%left T_AND
%right '!'
%left '+' '-'
%left '*' '/'
%token T_ELSE
%nonassoc IF_ONLY
%nonassoc T_ELSE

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
    | T_IF '(' boolean ')' stmt %prec IF_ONLY {
          $$ = new ast::if_stmt($3, $5);
      }
    | '{' seq '}' { $$ = $2; }
    | T_IF '(' boolean ')' stmt T_ELSE stmt {
          $$ = new ast::if_stmt($3, $5, $7);
      }
    ;

boolean:
      boolean T_AND boolean {
          $$ = new ast::logical_expr($1, $3, "&&");
      }
    | boolean T_OR boolean {
          $$ = new ast::logical_expr($1, $3, "||");
      }
    | '!' boolean { $$ = new ast::not_expr($2); }
    | '(' boolean ')' { $$ = $2; }
    | expr T_RELOP expr {
          $$ = new ast::relational_expr($1, $3, *$2);
          delete $2;
      }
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
