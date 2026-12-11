// ЛР2, вариант 10: объект в динамической памяти
#include <iostream>

// ==== BEGIN VARIANT 10 ====
class HeapObj {
public:
    int value;

    __declspec(noinline) HeapObj() : value(0) { std::cout << "VARIANT 10: constructor\n"; }
    __declspec(noinline) ~HeapObj() { std::cout << "VARIANT 10: destructor\n"; }
    __declspec(noinline) void setValue(int v) { value = v; }
    __declspec(noinline) int getValue() const { return value; }
};

__declspec(noinline) void runVariant10() {
    std::cout << "VARIANT 10\n";
    HeapObj* p = new HeapObj();
    p->setValue(9);
    volatile int viaProperty = p->value;
    volatile int viaMethod = p->getValue();
    delete p;
    std::cout << "VARIANT 10: " << viaProperty << " " << viaMethod << "\n";
}
// ==== END VARIANT 10 ====

int main() {
    runVariant10();
    return 0;
}
