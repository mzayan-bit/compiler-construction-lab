cs424 lab 10 - translating logical and relational expressions

run from the repository root

task 1
bison -d -v -o lab10_task1.tab.c lab10/task1.y
flex -o lab10_scan1.cpp lab10/task1.l
g++ -I lab10 -x c++ lab10_task1.tab.c lab10_scan1.cpp lab10/ast.cpp -o lab10_task1
./lab10_task1 lab10/samples/and.txt
./lab10_task1 lab10/samples/or_not.txt
./lab10_task1 lab10/samples/mixed.txt
./lab10_task1 lab10/samples/invalid_logic.txt

task 2
bison -d -v -o lab10_task2.tab.c lab10/task2.y
flex -o lab10_scan2.cpp lab10/task2.l
g++ -I lab10 -x c++ lab10_task2.tab.c lab10_scan2.cpp lab10/ast.cpp -o lab10_task2
./lab10_task2 lab10/samples/if_else.txt
./lab10_task2 lab10/samples/nested.txt
./lab10_task2 lab10/samples/invalid_else.txt

task 1 adds or and not to the and example
task 2 adds if else and nested blocks
both tasks use ast.h and ast.cpp

logical operators are && || and !
relational operators are < > <= >= == and !=
conditions use comparisons as in the manual
arithmetic supports integers and + - * / with parentheses
bare identifiers as conditions unary minus and loops are not included

and binds more tightly than or and not binds more tightly than both
this corrects the reversed and or declarations in the handout
else belongs to the nearest unmatched if unless braces change the grouping

and skips the right side when the left is false
or skips the right side when the left is true
not swaps the true and false labels

this translator prints intermediate code and does not execute it
label numbers can differ from the handout while keeping the same jumps
invalid samples should print syntax error and return a nonzero exit code
