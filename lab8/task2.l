%option noyywrap
%{
#include <cstdlib>
#include <string>
namespace ast { class expr; class stmt; }
#include "lab8_task2.tab.h"
%}

%%
[ \t\r\n]+ {}
"if" { return T_IF; }
"while" { return T_WHILE; }
"do" { return T_DO; }
[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.name = new std::string(yytext);
    return T_ID;
}
[0-9]+ { yylval.value = atoi(yytext); return NUM; }
. { return yytext[0]; }
%%
