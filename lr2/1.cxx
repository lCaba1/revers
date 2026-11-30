#include <iostream>

int main() {
    int i;

    i = 0;
    for (; i < 3; i++) {
        std::cout << i << ' ';
    }
    std::cout << '\n';

    i = 0;
    while (i < 3) {
        std::cout << i << ' ';
        i++;
    }
    std::cout << '\n';

    i = 0;
    do {
        std::cout << i << ' ';
        i++;
    } while (i < 3);
    std::cout << '\n';
}