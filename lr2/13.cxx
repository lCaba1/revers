#include <iostream>
#include <exception>

int main() {
    try {
        throw std::exception();
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
    }

    try {
        throw 404;
    } catch (...) {
        std::cerr << "...\n";
    }
}