cs424 lab 7 - parsing through bison with ambiguous grammars

run these commands from the repository root

bison -d -v -o lab7.tab.c lab7/task1_calculator.y
flex -o lab7_scanner.cpp lab7/task1_calculator.l
g++ -x c++ lab7.tab.c lab7_scanner.cpp -o lab7_task1 -lm

./lab7_task1 lab7/samples/operators.txt
./lab7_task1 lab7/samples/decimals.txt
./lab7_task1 lab7/samples/precedence.txt
./lab7_task1 lab7/samples/invalid.txt
./lab7_task1 lab7/samples/division_zero.txt

each expression ends with a newline as in the lab 7 example
no semicolons are used
numbers can be integers or decimals such as 2 and 2.5
unary minus and exponent notation are not included in the number rule
negative results can be obtained through subtraction

plus and minus have the lowest precedence
multiplication and division have higher precedence
exponentiation has the highest operator precedence and groups from the right
parentheses change the order

2^3^2 gives 512 because it means 2^(3^2)
10-3-2 gives 5 because it means (10-3)-2
the last two samples should print errors and return a nonzero exit code
lab7.output contains the parser states from bison -v
