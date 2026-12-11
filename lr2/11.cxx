// ЛР2, вариант 11: + - * / и натуральный логарифм для int и double в одном выражении
#include <iostream>
#include <cmath>

// ==== BEGIN VARIANT 11 ====
__declspec(noinline) void runVariant11() {
    std::cout << "VARIANT 11\n";
    volatile int a = 9, b = 4, c = 3;
    volatile double x = 2.5, y = 0.5, z = 4.0;

    volatile double result = (a + b) * (a - c) / c + (x + y) * (x - y) / z + std::log(x) + std::log(a);
    std::cout << "VARIANT 11: result = " << result << "\n";
}
// ==== END VARIANT 11 ====

int main() {
    runVariant11();
    return 0;
}
