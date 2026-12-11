// ЛР2, вариант 9: объект с глобальной областью видимости
#include <iostream>

// ==== BEGIN VARIANT 9 ====
class GlobalObj {
public:
    int value;

    __declspec(noinline) GlobalObj() : value(0) { std::cout << "VARIANT 9: constructor (before main)\n"; }
    __declspec(noinline) ~GlobalObj() { std::cout << "VARIANT 9: destructor (after main)\n"; }
    __declspec(noinline) void setValue(int v) { value = v; }
    __declspec(noinline) int getValue() const { return value; }
};

GlobalObj globalObj;

__declspec(noinline) void runVariant9() {
    std::cout << "VARIANT 9\n";
    globalObj.setValue(8);
    volatile int viaProperty = globalObj.value;
    volatile int viaMethod = globalObj.getValue();
    std::cout << "VARIANT 9: " << viaProperty << " " << viaMethod << "\n";
}
// ==== END VARIANT 9 ====

int main() {
    runVariant9();
    return 0;
}
