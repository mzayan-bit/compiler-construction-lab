%option noyywrap
%{
#include <cstdlib>
#include <string>
namespace ast { class expr; class boolean_expr; class stmt; }
#include "lab10_task2.tab.h"
%}

%%
[ \t\r\n]+ {}
"if" { return T_IF; }
"&&" { return T_AND; }
"||" { return T_OR; }
"<="|">="|"=="|"!="|"<"|">" {
    yylval.name = new std::string(yytext);
    return T_RELOP;
}
"else" { return T_ELSE; }
[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.name = new std::string(yytext);
    return T_ID;
}
[0-9]+ { yylval.value = atoi(yytext); return NUM; }
. { return yytext[0]; }
%%
