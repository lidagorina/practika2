
clang++ -E main.cpp -o main.i
clang++ -E fun.cpp -o fun.i

clang++ -S main.i -o main.s
clang++ -S fun.i -o fun.s

clang++ -c main.s -o main.o
clang++ -c fun.s -o fun.o

clang++ main.o fun.o -o proverka
