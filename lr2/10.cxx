#include <iostream>

class c {
public:
    volatile int p = 10;
    volatile int m() volatile { return this->p; }

    c() {
        std::cout << this->p << ' ';
    }
    ~c() {
        std::cout << this->p << '\n';
    }
};

int main() {
    volatile int (c::* volatile M)() volatile = &c::m;

    volatile c* volatile o = new volatile c();
    volatile int p = o->p;
    volatile int m = (o->*M)();
    std::cout << p << ' ' << m << '\n';
}

/*

*/