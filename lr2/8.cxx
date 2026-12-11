// ЛР2, вариант 8: объект в стековой памяти
#include <iostream>

// ==== BEGIN VARIANT 8 ====
class StackObj {
public:
    int value;

    __declspec(noinline) StackObj() : value(0) { std::cout << "VARIANT 8: constructor\n"; }
    __declspec(noinline) ~StackObj() { std::cout << "VARIANT 8: destructor\n"; }
    __declspec(noinline) void setValue(int v) { value = v; }
    __declspec(noinline) int getValue() const { return value; }
};

__declspec(noinline) void runVariant8() {
    std::cout << "VARIANT 8\n";
    {
        StackObj obj;
        obj.setValue(5);
        volatile int viaProperty = obj.value;
        volatile int viaMethod = obj.getValue();
        std::cout << "VARIANT 8: " << viaProperty << " " << viaMethod << "\n";
    }
    std::cout << "VARIANT 8: after scope\n";
}
// ==== END VARIANT 8 ====

int main() {
    runVariant8();
    return 0;
}
