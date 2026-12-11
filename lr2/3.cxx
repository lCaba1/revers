// ЛР2, вариант 3: switch (4 case, из них 3 с break, и default)
#include <iostream>

// ==== BEGIN VARIANT 3 ====
__declspec(noinline) void runVariant3(volatile int code) {
    std::cout << "VARIANT 3\n";
    volatile int result = 0;

    switch (code) {
    case 5:
        result = 50;
        break;
    case 20:
        result = 200;
        break;
    case 77:
        result = 770;
    case 300:
        result += 3000;
        break;
    default:
        result = -1;
        break;
    }
    std::cout << "VARIANT 3: code = " << code << ", result = " << result << "\n";
}
// ==== END VARIANT 3 ====

int main() {
    runVariant3(77);
    return 0;
}
