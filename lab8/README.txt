cs424 lab 8 - syntax trees and intermediate code generation

run from the repository root

task 1
bison -d -v -o lab8_task1.tab.c lab8/task1.y
flex -o lab8_scan1.cpp lab8/task1.l
g++ -I lab8 -x c++ lab8_task1.tab.c lab8_scan1.cpp -o lab8_task1
./lab8_task1 lab8/samples/expressions.txt
./lab8_task1 lab8/samples/manual.txt
./lab8_task1 lab8/samples/invalid_expr.txt

task 2
bison -d -v -o lab8_task2.tab.c lab8/task2.y
flex -o lab8_scan2.cpp lab8/task2.l
g++ -I lab8 -x c++ lab8_task2.tab.c lab8_scan2.cpp -o lab8_task2
./lab8_task2 lab8/samples/while.txt
./lab8_task2 lab8/samples/do_while.txt
./lab8_task2 lab8/samples/nested.txt
./lab8_task2 lab8/samples/invalid_loop.txt

task 1 adds subtraction division and parentheses
task 2 also adds while and do while loops and blocks
both tasks use the shared ast.h file based on lab 5

assignments end with a semicolon
a do while statement also ends with a semicolon
conditions use zero for false and nonzero for true
numbers are integers as in the lab 8 example
relational operators else unary minus and declarations are not included

this program prints intermediate code and does not execute it
syntax errors return a nonzero exit code and produce no intermediate code
expression nodes produce temporary names such as .t0
loop and if nodes produce labels such as .L0
while checks its condition before the body and do while checks after it
