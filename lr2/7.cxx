#include <iostream>

int main() {
    int* a = new int[3]{0};
    for (int i = 0; i < 3; i++) {
        a[i] = i;
        std::cout << a[i] << ' ';
    }
    std::cout << '\n';

    int (*m)[3] = new int[3][3]{0};
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            m[i][j] = i + j;
            std::cout << m[i][j] << ' ';
        }
        std::cout << '\n';
    }

    delete[] a;
    delete[] m;
}