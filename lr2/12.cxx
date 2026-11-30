#include <iostream>

int main() {
    std::cout << sizeof(0) << '\n' << static_cast<double>(0) << ' ' << reinterpret_cast<double*>(0) << '\n';
}