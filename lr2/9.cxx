#include <iostream>

class c {
public:
    volatile int p = 9;
    volatile int m() volatile { return this->p; }

    c() {
        std::cout << this->p << ' ';
    }
    ~c() {
        std::cout << this->p << '\n';
    }
};

volatile c o;

int main() {
    volatile int (c::* volatile M)() volatile = &c::m;

    volatile int p = o.p;
    volatile int m = (o.*M)();
    std::cout << p << ' ' << m << '\n';
}

/*

*/
