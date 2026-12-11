// ЛР2, вариант 5: метод с параметрами-объектами (по значению и по ссылке)
#include <iostream>

// ==== BEGIN VARIANT 5 ====
class Box {
public:
    int w;
    int h;
    int d;

    __declspec(noinline) Box(int width, int height, int depth) : w(width), h(height), d(depth) {}

    __declspec(noinline) Box combine(Box other, Box& target) {
        std::cout << "VARIANT 5: in combine: " << other.w << " " << target.w << "\n";
        Box result(this->w + other.w, this->h + other.h, this->d + other.d);
        target.w = 0;
        target.h = 0;
        target.d = 0;
        return result;
    }
};

__declspec(noinline) void runVariant5() {
    std::cout << "VARIANT 5\n";
    Box a(1, 2, 3);
    Box b(10, 20, 30);
    Box c(100, 200, 300);
    Box r = a.combine(b, c);
    std::cout << "VARIANT 5: r.w = " << r.w << ", b.w = " << b.w << ", c.w = " << c.w << "\n";
}
// ==== END VARIANT 5 ====

int main() {
    runVariant5();
    return 0;
}
