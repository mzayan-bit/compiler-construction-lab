%option noyywrap
%{
#include <cstdlib>
#include "calculator.tab.h"
%}

%%
[ \t\r\n]+ {}

[0-9]+(\.[0-9]+)? {
    // pass the number value to bison
    yylval.value = atof(yytext);
    return NUM;
}

. { return yytext[0]; }
%%
