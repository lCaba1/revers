#include <iostream>

class c {
public:
    char p = 'p';
    char m() { return 'm'; }
};

c o;

int main() {
    std::cout << o.p << ' ' << o.m() << '\n';
}