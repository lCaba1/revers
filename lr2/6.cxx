// ЛР2, вариант 6: локальные массивы в стеке (одномерный и двумерный)
#include <iostream>

// ==== BEGIN VARIANT 6 ====
__declspec(noinline) void runVariant6() {
    std::cout << "VARIANT 6\n";

    // одномерный массив: объявление с инициализацией, запись, чтение
    volatile int line[3] = { 11, 22, 33 };
    line[1] = 99;
    volatile int v1 = line[2];
    std::cout << "VARIANT 6: 1D done, v1 = " << v1 << "\n";

    // двумерный массив: объявление с инициализацией, запись, чтение
    volatile int grid[2][2] = { { 5, 6 }, { 7, 8 } };
    grid[1][1] = 77;
    volatile int v2 = grid[0][1];
    std::cout << "VARIANT 6: 2D done, v2 = " << v2 << "\n";
}
// ==== END VARIANT 6 ====

int main() {
    runVariant6();
    return 0;
}
