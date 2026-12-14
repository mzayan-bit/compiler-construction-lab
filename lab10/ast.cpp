#include "ast.h"

namespace ast {
int t_idx = 0;
int l_idx = 0;

string temp() {
    stringstream s;
    s << ".t" << t_idx++;
    return s.str();
}

string label() {
    stringstream s;
    s << ".L" << l_idx++;
    return s.str();
}

void relational_expr::jumping(string yes, string no) {
    expr* l = left->rvalue();
    expr* r = right->rvalue();
    cout << "if " << l->str() << " " << sign << " "
         << r->str() << " goto " << yes << "\n";
    cout << "goto " << no << "\n";
}

void logical_expr::jumping(string yes, string no) {
    string next = label();
    if (sign == "&&") {
        // check the right side only if the left is true
        left->jumping(next, no);
    } else {
        // check the right side only if the left is false
        left->jumping(yes, next);
    }
    cout << next << ":\n";
    right->jumping(yes, no);
}

void not_expr::jumping(string yes, string no) {
    // swap the true and false jumps
    child->jumping(no, yes);
}

void if_stmt::gen() {
    string yes = label();
    string no = label();
    test->jumping(yes, no);
    cout << yes << ":\n";
    if (body != NULL)
        body->gen();
    if (other != NULL) {
        string end = label();
        cout << "goto " << end << "\n";
        cout << no << ":\n";
        other->gen();
        cout << end << ":\n";
    } else {
        cout << no << ":\n";
    }
}
}
