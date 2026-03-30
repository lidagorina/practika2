CXX = clang++

all: proverka #то что хочу получить. исполняемый файл
# priverka зависит от мэин о и фан о
proverka: main.o fun.o #машин код. объект файл бинарный код 
	$(CXX) main.o fun.o -o proverka 
#если зотя бы один файл поменялся, то нужно пере создать файл проверка

# мэин о зависит от мэин спп / если мэин спп поменялся, то нужно пересоздавать мэин о
main.o: main.cpp
	$(CXX) -E main.cpp -o main.i
	$(CXX) -S main.i -o main.s
	$(CXX) -c main.s -o main.o

#аналогично
fun.o: fun.cpp
	$(CXX) -E fun.cpp -o fun.i
	$(CXX) -S fun.i -o fun.s
	$(CXX) -c fun.s -o fun.o

#clean: 
#	rm -f *.i *.o *.s 