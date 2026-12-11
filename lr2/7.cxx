// ЛР2, вариант 7: массивы в динамической памяти (одномерный и двумерный)
#include <iostream>

// ==== BEGIN VARIANT 7 ====
__declspec(noinline) void runVariant7() {
    std::cout << "VARIANT 7\n";
    volatile int i = 1;
    volatile int j = 2;

    // одномерный: выделение, запись, чтение, освобождение
    int* line = new int[4];
    line[i] = 55;
    volatile int v1 = line[i];
    delete[] line;
    std::cout << "VARIANT 7: 1D done, v1 = " << v1 << "\n";

    // двумерный: массив указателей на строки
    int** table = new int*[2];
    table[0] = new int[4];
    table[1] = new int[4];
    table[i][j] = 66;
    volatile int v2 = table[i][j];
    delete[] table[0];
    delete[] table[1];
    delete[] table;
    std::cout << "VARIANT 7: 2D done, v2 = " << v2 << "\n";
}
// ==== END VARIANT 7 ====

int main() {
    runVariant7();
    return 0;
}
