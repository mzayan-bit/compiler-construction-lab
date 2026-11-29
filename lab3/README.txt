cs424 lab 3 predictive parsing

task 1:
flex lab3/task1_assignment_parser.l
g++ lex.yy.c -o task1
./task1 lab3/samples/task1_valid.txt
./task1 lab3/samples/task1_invalid.txt

task 2:
flex lab3/task2_combined_parser.l
g++ lex.yy.c -o task2
./task2 lab3/samples/task2_valid.txt
./task2 lab3/samples/task2_invalid.txt
