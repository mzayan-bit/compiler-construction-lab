%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>

#define T_ID 1
#define T_NUM 2
#define T_IF 3
#define T_FOR 4
#define T_OTHER 5

int look;

void stmt();
void optexpr();
void expr();
void exprp();
void term();
void termp();
void factor();
void match(int t);
void error();
%}
%%
"if"                      { return T_IF; }
"for"                     { return T_FOR; }
"other"                   { return T_OTHER; }
[a-zA-Z_][a-zA-Z0-9_]*   { return T_ID; }
[0-9]+                    { return T_NUM; }
[+*();]                   { return yytext[0]; }
[ \t\r\n]+                {}
.                         { return yytext[0]; }
%%

void match(int t) {
    if (look == t)
        look = yylex();
    else
        error();
}

void stmt() {
    switch (look) {
        case T_ID:
        case T_NUM:
        case '(':
            expr();
            match(';');
            break;

        case T_IF:
            match(T_IF);
            match('(');
            expr();
            match(')');
            stmt();
            break;

        case T_FOR:
            match(T_FOR);
            match('(');
            optexpr();
            match(';');
            optexpr();
            match(';');
            optexpr();
            match(')');
            stmt();
            break;

        case T_OTHER:
            match(T_OTHER);
            break;

        default:
            error();
    }
}

void optexpr() {
    if (look == T_ID || look == T_NUM || look == '(')
        expr();
}

void expr() {
    term();
    exprp();
}

void exprp() {
    if (look == '+') {
        match('+');
        term();
        exprp();
    }
}

void term() {
    factor();
    termp();
}

void termp() {
    if (look == '*') {
        match('*');
        factor();
        termp();
    }
}

void factor() {
    if (look == T_ID)
        match(T_ID);
    else if (look == T_NUM)
        match(T_NUM);
    else if (look == '(') {
        match('(');
        expr();
        match(')');
    }
    else
        error();
}

void error() {
    printf("syntax error\n");
    exit(1);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("use: %s file\n", argv[0]);
        return 1;
    }

    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        printf("file not found\n");
        return 1;
    }

    look = yylex();
    stmt();

    if (look == 0)
        printf("valid input\n");
    else
        error();

    fclose(yyin);
    return 0;
}
