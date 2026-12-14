#ifndef LAB10_AST_H
#define LAB10_AST_H

#include <string>
#include <iostream>
#include <cstdlib>
#include <sstream>
using namespace std;

namespace ast {
string temp();
string label();

class node {};

class stmt : public node {
public:
    virtual void gen() {}
};

class expr : public node {
public:
    virtual expr* lvalue() {
        cerr << "invalid lvalue\n";
        exit(1);
    }
    virtual expr* rvalue() { return this; }
    virtual string str() { return ""; }
};

class boolean_expr : public node {
public:
    virtual void jumping(string yes, string no) = 0;
};
class relational_expr : public boolean_expr {
public:
    expr *left, *right;
    string sign;
    relational_expr(expr* l, expr* r, string s)
        : left(l), right(r), sign(s) {}
    void jumping(string yes, string no);
};
class logical_expr : public boolean_expr {
public:
    boolean_expr *left, *right;
    string sign;
    logical_expr(boolean_expr* l, boolean_expr* r, string s)
        : left(l), right(r), sign(s) {}
    void jumping(string yes, string no);
};
class not_expr : public boolean_expr {
public:
    boolean_expr* child;
    not_expr(boolean_expr* p) : child(p) {}
    void jumping(string yes, string no);
};
class if_stmt : public stmt {
public:
    boolean_expr* test;
    stmt *body, *other;
    if_stmt(boolean_expr* e, stmt* s, stmt* o = NULL)
        : test(e), body(s), other(o) {}
    void gen();
};

class eval : public stmt {
public:
    expr* left;
    eval(expr* e) : left(e) {}
    void gen() { left->rvalue(); }
};

class seq : public stmt {
public:
    stmt *left, *right;
    seq(stmt* l, stmt* r) : left(l), right(r) {}
    void gen() {
        if (left) left->gen();
        if (right) right->gen();
    }
};

class assign : public expr {
public:
    expr *left, *right;
    assign(expr* l, expr* r) : left(l), right(r) {}
    expr* rvalue() {
        expr* l = left->lvalue();
        expr* r = right->rvalue();
        cout << l->str() << "=" << r->str() << "\n";
        return r;
    }
};

class id : public expr {
public:
    string name;
    id(string s) : name(s) {}
    expr* lvalue() { return this; }
    string str() { return name; }
};

class num : public expr {
public:
    int value;
    num(int n) : value(n) {}
    string str() {
        stringstream s;
        s << value;
        return s.str();
    }
};
class op : public expr {
public:
    string sign;
    expr *left, *right;
    op(string s, expr* l, expr* r) : sign(s), left(l), right(r) {}
    expr* rvalue() {
        // make code for the two operands
        string name = temp();
        expr* l = left->rvalue();
        expr* r = right->rvalue();
        cout << name << "=" << l->str() << sign << r->str() << "\n";
        return new id(name);
    }
};
}

#endif
