cs424 lab 6 - parsing through bison
Muhammad Zayan - 2023554

run from the project folder or extracted submission folder

bison -d -o calculator.tab.c lab6/task1_calculator.y
flex -o scanner.cpp lab6/task1_calculator.l
g++ -x c++ calculator.tab.c scanner.cpp -o lab6_task1

./lab6_task1 lab6/samples/operators.txt
./lab6_task1 lab6/samples/decimals.txt
./lab6_task1 lab6/samples/precedence.txt
./lab6_task1 lab6/samples/invalid.txt
./lab6_task1 lab6/samples/division_zero.txt

run bison first because flex uses the generated calculator.tab.h header
each expression must end with a semicolon
results use six digits after the decimal point as in the manual
multiplication and division are evaluated before addition and subtraction
parentheses change the evaluation order
subtraction and division group from left to right
syntax errors and division by zero return a nonzero exit code

number input follows the manual pattern such as 2 or 2.5
unary minus scientific notation and numbers such as .5 are not included
negative results such as 2-5 are supported

the report includes the three original terminal screenshots
