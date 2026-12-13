cs424 lab 9 - intermediate code for expressions

run from the repository root

flex -o lab9_scan.cpp lab9/task1.l
g++ -I lab9 lab9_scan.cpp -o lab9_task1

./lab9_task1 lab9/samples/precedence.txt
./lab9_task1 lab9/samples/manual.txt
./lab9_task1 lab9/samples/condition.txt
./lab9_task1 lab9/samples/grouping.txt
./lab9_task1 lab9/samples/invalid.txt
./lab9_task1 lab9/samples/invalid_lvalue.txt

this lab uses flex and a recursive descent parser
bison is not used
mul and mulp handle multiplication and division below add and addp
this gives multiplication and division higher precedence

operator chains follow the right grouping used in the manual example
10-3-2 is translated as 10-(3-2)
24/6/2 is translated as 24/(6/2)
this is different from the usual left grouping in c

programs must be enclosed in braces
expression statements end with a semicolon
identifiers and integer numbers are supported
parentheses are used around if conditions
parenthesized arithmetic unary minus comparisons and loops are not added
assignment can be chained as in a=b=3

syntax trees generate intermediate code using t.0 and .L0 style names
this translator does not execute the generated code
invalid syntax and invalid assignment targets return a nonzero exit code
