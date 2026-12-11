// ЛР2, вариант 1: циклы for, while, do-while
#include <iostream>

// ==== BEGIN VARIANT 1 ====
__declspec(noinline) void runVariant1() {
    std::cout << "VARIANT 1\n";
    volatile int total = 0;

    // for: счётчик, его увеличение, тело, проверка условия
    for (volatile int i = 0; i < 4; ++i) {
        total += 2;
    }
    std::cout << "VARIANT 1: for done\n";

    // while
    volatile int w = 10;
    while (w > 6) {
        total += w;
        --w;
    }
    std::cout << "VARIANT 1: while done\n";

    // do while
    volatile int d = 0;
    do {
        total += 3;
        ++d;
    } while (d < 3);
    std::cout << "VARIANT 1: do-while done\n";

    std::cout << "VARIANT 1: total = " << total << "\n";
}
// ==== END VARIANT 1 ====

int main() {
    runVariant1();
    return 0;
}
