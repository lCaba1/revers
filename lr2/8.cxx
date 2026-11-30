#include <iostream>

class c {
public:
    char p = 'p';
    char m() { return 'm'; }
};

int main() {
    c o;
    std::cout << o.p << ' ' << o.m() << '\n';
}