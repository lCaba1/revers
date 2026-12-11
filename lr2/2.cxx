// ЛР2, вариант 2: тернарный оператор и if / else if / else
#include <iostream>

// ==== BEGIN VARIANT 2 ====
__declspec(noinline) void runVariant2() {
    std::cout << "VARIANT 2\n";

    // 1) тернарный оператор
    volatile int n = -5;
    volatile int t = (n >= 0) ? n + 100 : n - 100;
    std::cout << "VARIANT 2: ternary done, t = " << t << "\n";

    // 2) if / else if / else (в каждой ветке своя переменная)
    volatile int score = 62;
    volatile int level = 7;
    volatile int resIf = 0;
    volatile int resElseIf1 = 0;
    volatile int resElseIf2 = 0;
    volatile int resElse = 0;

    if (score > 90 && level > 5) {
        resIf = 1;
    }
    else if (score > 60 && level > 5) {
        resElseIf1 = 2;
    }
    else if (score > 30) {
        resElseIf2 = 3;
    }
    else {
        resElse = 4;
    }
    std::cout << "VARIANT 2: if chain done: "
        << resIf << resElseIf1 << resElseIf2 << resElse << "\n";
}
// ==== END VARIANT 2 ====

int main() {
    runVariant2();
    return 0;
}
