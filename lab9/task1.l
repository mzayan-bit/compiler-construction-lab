%option noyywrap
%{
#include <cstdio>
#include "ast.h"

const int T_IF = 310;
const int T_ID = 350;
const int T_NUM = 360;
const int T_ADD = 380;
const int T_MUL = 390;
int look;
int line = 1;

void match(int t);
void error();
ast::stmt* program();
ast::stmt* block();
ast::stmt* stmts();
ast::stmt* stmt();
ast::expr* expr();
ast::expr* rp();
ast::expr* rel();
ast::expr* add();
ast::op* addp();
ast::expr* mul();
ast::op* mulp();
ast::expr* factor();
%}

%%
[ \t\r]+ {}
\n { line++; }
"if" { return T_IF; }
[+-] { return T_ADD; }
[*/] { return T_MUL; }
[a-zA-Z_][a-zA-Z0-9_]* { return T_ID; }
[0-9]+ { return T_NUM; }
. { return yytext[0]; }
%%

void match(int t) {
    if (look == t)
        look = yylex();
    else
        error();
}

void error() {
    cerr << "syntax error on line " << line << "\n";
    exit(1);
}

ast::stmt* program() {
    return block();
}

ast::stmt* block() {
    match('{');
    ast::stmt* s = stmts();
    match('}');
    return s;
}

ast::stmt* stmts() {
    if (look == '}')
        return NULL;
    ast::stmt* left = stmt();
    ast::stmt* right = stmts();
    return new ast::seq(left, right);
}

ast::stmt* stmt() {
    ast::expr* e;
    ast::stmt* s;
    switch (look) {
        case T_ID:
        case T_NUM:
            e = expr();
            match(';');
            return new ast::eval(e);
        case T_IF:
            match(T_IF);
            match('(');
            e = expr();
            match(')');
            s = stmt();
            return new ast::if_stmt(e, s);
        case '{':
            return block();
        default:
            error();
    }
    return NULL;
}

ast::expr* expr() {
    ast::expr* left = rel();
    ast::expr* right = rp();
    if (right == NULL)
        return left;
    return new ast::assign(left, right);
}

ast::expr* rp() {
    if (look == '=') {
        match('=');
        return expr();
    }
    if (look == ')' || look == ';')
        return NULL;
    error();
    return NULL;
}

ast::expr* rel() {
    return add();
}

ast::expr* add() {
    ast::expr* left = mul();
    ast::op* rest = addp();
    if (rest == NULL)
        return left;
    rest->left = left;
    return rest;
}

ast::op* addp() {
    if (look != T_ADD)
        return NULL;
    string sign(yytext);
    match(T_ADD);
    ast::expr* right = mul();
    ast::op* next = addp();
    ast::op* p = new ast::op(sign, NULL, NULL);
    if (next != NULL) {
        next->left = right;
        p->right = next;
    } else {
        p->right = right;
    }
    return p;
}

ast::expr* mul() {
    ast::expr* left = factor();
    ast::op* rest = mulp();
    if (rest == NULL)
        return left;
    rest->left = left;
    return rest;
}

ast::op* mulp() {
    if (look != T_MUL)
        return NULL;
    // save the operator before reading the next token
    string sign(yytext);
    match(T_MUL);
    ast::expr* right = factor();
    ast::op* next = mulp();
    ast::op* p = new ast::op(sign, NULL, NULL);
    if (next != NULL) {
        next->left = right;
        p->right = next;
    } else {
        p->right = right;
    }
    return p;
}

ast::expr* factor() {
    string name(yytext);
    if (look == T_ID) {
        match(T_ID);
        return new ast::id(name);
    }
    if (look == T_NUM) {
        int n = atoi(yytext);
        match(T_NUM);
        return new ast::num(n);
    }
    error();
    return NULL;
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        cerr << "use: " << argv[0] << " file\n";
        return 1;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == NULL) {
        cerr << "file not found\n";
        return 1;
    }
    look = yylex();
    ast::stmt* s = program();
    if (look != 0)
        error();
    // generate code after parsing the whole input
    if (s != NULL)
        s->gen();
    fclose(yyin);
    return 0;
}
