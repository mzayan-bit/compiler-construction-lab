%option noyywrap
%{
#include <stdlib.h>
#include "lab7.tab.h"
%}

%%
[ \t\r]+ {}
[0-9]+(\.[0-9]+)? {
    // send the number to bison
    yylval.value = atof(yytext);
    return NUM;
}
\n { return '\n'; }
.  { return yytext[0]; }
%%
