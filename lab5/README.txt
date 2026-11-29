cs424 lab 5 - syntax trees and intermediate code generation
Muhammad Zayan - 2023554

run these commands from the project or extracted submission folder

flex -o scanner.cpp lab5/task1_loops.l
g++ -I lab5 scanner.cpp -o lab5_task1
./lab5_task1 lab5/samples/manual.txt
./lab5_task1 lab5/samples/while.txt
./lab5_task1 lab5/samples/do_while.txt
./lab5_task1 lab5/samples/invalid.txt
./lab5_task1 lab5/samples/invalid_lvalue.txt

the output is intermediate code not the result of executing the input
while checks the condition before the body
do while checks the condition after the body
labels may have different numbers depending on the nested statements
this follows lab five grammar with assignments if while do while and blocks
arithmetic operators and declarations are not part of this lab grammar

screenshots to take with the source file open in the editor
one: compile and run manual.txt
 two: run while.txt and do_while.txt
three: run invalid.txt and invalid_lvalue.txt
save the png files under images before adding them to the report
