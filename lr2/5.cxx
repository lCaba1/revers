#include <iostream>

class c {
public:
    void m(std::string v, std::string& r) {
        std::cout << v << ' ' << r << '\n';
    }
};

int main() {
    std::string v = "v";
    std::string r = "r";

    c o;
    o.m(v, r);
}