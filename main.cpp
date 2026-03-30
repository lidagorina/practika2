#include <iostream>
#include "fun.h"
using namespace std;

int main(){

    double Ra = 2;

    cout << "введите радиус круга: " << endl;
    cin >> Ra;

    double S_Ar = circle_area(Ra);
    cout << S_Ar << endl;



    return 0;
}