// ЛР2, вариант 13: try / catch (типизированные) / catch(...)
#include <iostream>

// ==== BEGIN VARIANT 13 ====
__declspec(noinline) void thrower(volatile int code) {
    if (code == 1) {
        throw 7;
    }
    if (code == 2) {
        throw 2.5;
    }
    throw 'x';
}

__declspec(noinline) void runVariant13(volatile int code) {
    std::cout << "VARIANT 13: code = " << code << "\n";
    try {
        std::cout << "VARIANT 13: in try\n";
        thrower(code);
        std::cout << "VARIANT 13: after thrower (not reached)\n";
    }
    catch (int e) {
        std::cout << "VARIANT 13: caught int " << e << "\n";
    }
    catch (double e) {
        std::cout << "VARIANT 13: caught double " << e << "\n";
    }
    catch (...) {
        std::cout << "VARIANT 13: caught other type\n";
    }
}
// ==== END VARIANT 13 ====

int main() {
    runVariant13(1);
    runVariant13(2);
    runVariant13(3);
    return 0;
}
