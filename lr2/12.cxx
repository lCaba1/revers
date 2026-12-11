// ЛР2, вариант 12: sizeof, static_cast, reinterpret_cast (int -> double)
#include <iostream>

// ==== BEGIN VARIANT 12 ====
struct Packet {
    int id;
    double value;
    char tag;
};

__declspec(noinline) void runVariant12() {
    std::cout << "VARIANT 12\n";

    // sizeof: размер структуры (24 байта) - число 24 в коде
    volatile size_t packetSize = sizeof(Packet);

    volatile int whole = 42;
    volatile long long raw = 0x40091EB851EB851FLL;

    // static_cast: настоящее преобразование int -> double
    volatile double converted = static_cast<double>(whole);

    // reinterpret_cast: те же 8 байт читаются как double (3.14)
    volatile double reinterpreted = reinterpret_cast<volatile double&>(raw);

    std::cout << "VARIANT 12: sizeof = " << packetSize
        << ", static_cast = " << converted
        << ", reinterpret_cast = " << reinterpreted << "\n";
}
// ==== END VARIANT 12 ====

int main() {
    runVariant12();
    return 0;
}
