#include <iostream>

class c {
public:
    void m(char v, char& r, char* p) {
        std::cout << v << ' ' << r << ' ' << *p << '\n';
    }
};

int main() {
    char v = 'v';
    char r = 'r';
    char p = 'p';

    c o;
    o.m(v, r, &p);
}