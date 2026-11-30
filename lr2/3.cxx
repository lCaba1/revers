#include <iostream>

int main() {
    int s;
    std::cin >> s;

    switch (s) {
        case 1:
            std::cout << "1\n";
            break;
        case 2:
            std::cout << "2\n";
            break;
        case 3:
            std::cout << "3\n";
            break;
        default:
            std::cout << "!1\n";
            std::cout << "!2\n";
            std::cout << "!3\n";
            break;
    }
}