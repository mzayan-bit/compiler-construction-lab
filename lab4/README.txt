cs424 lab 4 - lexical analyzers and symbol tables
Muhammad Zayan - 2023554

run these commands from the extracted submission folder

flex -o scanner.cpp lab4/task1_scopes.l
g++ -I lab4 scanner.cpp -o task1
./task1 lab4/samples/valid.txt
./task1 lab4/samples/duplicate.txt
./task1 lab4/samples/shadowing.txt
./task1 lab4/samples/undeclared.txt
./task1 lab4/samples/scope_error.txt
./task1 lab4/samples/syntax_error.txt

the parser stops on the first error and returns a nonzero exit code
variables are printed with the type found in the nearest scope
declarations come before statements in each block
expressions support integers identifiers addition multiplication and parentheses
this lab checks declarations and scopes but does not evaluate expressions or check type compatibility
