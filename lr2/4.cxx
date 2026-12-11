// ЛР2, вариант 4: метод класса с тремя параметрами (значение, ссылка, указатель)
#include <iostream>

// ==== BEGIN VARIANT 4 ====
class Calculator {
public:
    int factor;

    __declspec(noinline) int fun(int byValue, int& byRef, int* byPtr) {
        std::cout << "VARIANT 4: in fun: " << byValue << " " << byRef << " " << *byPtr << "\n";
        byRef = byRef + byValue;
        *byPtr = *byPtr * this->factor;
        return byValue + byRef + *byPtr;
    }
};

__declspec(noinline) void runVariant4() {
    std::cout << "VARIANT 4\n";
    Calculator calc;
    calc.factor = 3;
    volatile int a = 10;
    int b = 20;
    int c = 30;
    int r = calc.fun(a, b, &c);
    std::cout << "VARIANT 4: r = " << r << ", b = " << b << ", c = " << c << "\n";
}
// ==== END VARIANT 4 ====

int main() {
    runVariant4();
    return 0;
}
