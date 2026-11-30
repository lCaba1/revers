#include <iostream>

class c {
public:
    char p = 'p';
    char m() { return 'm'; }
};

int main() {
    c* o = new c();
    std::cout << o->p << ' ' << o->m() << '\n';
    delete o;
}