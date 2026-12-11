// ЛР2: все варианты 1-13 в одном файле
#include <iostream>
#include <cmath>

// ==================== ВАРИАНТ 1 ====================
__declspec(noinline) void runVariant1() {
    std::cout << "VARIANT 1\n";
    volatile int total = 0;

    // for: счётчик, его увеличение, тело, проверка условия
    for (volatile int i = 0; i < 4; ++i) {
        total += 2;
    }
    std::cout << "VARIANT 1: for done\n";

    // while
    volatile int w = 10;
    while (w > 6) {
        total += w;
        --w;
    }
    std::cout << "VARIANT 1: while done\n";

    // do while
    volatile int d = 0;
    do {
        total += 3;
        ++d;
    } while (d < 3);
    std::cout << "VARIANT 1: do-while done\n";

    std::cout << "VARIANT 1: total = " << total << "\n";
}

// ==================== ВАРИАНТ 2 ====================
__declspec(noinline) void runVariant2() {
    std::cout << "VARIANT 2\n";

    // 1) тернарный оператор
    volatile int n = -5;
    volatile int t = (n >= 0) ? n + 100 : n - 100;
    std::cout << "VARIANT 2: ternary done, t = " << t << "\n";

    // 2) if / else if / else (в каждой ветке своя переменная)
    volatile int score = 62;
    volatile int level = 7;
    volatile int resIf = 0;
    volatile int resElseIf1 = 0;
    volatile int resElseIf2 = 0;
    volatile int resElse = 0;

    if (score > 90 && level > 5) {
        resIf = 1;
    }
    else if (score > 60 && level > 5) {
        resElseIf1 = 2;
    }
    else if (score > 30) {
        resElseIf2 = 3;
    }
    else {
        resElse = 4;
    }
    std::cout << "VARIANT 2: if chain done: "
        << resIf << resElseIf1 << resElseIf2 << resElse << "\n";
}

// ==================== ВАРИАНТ 3 ====================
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

// ==================== ВАРИАНТ 4 ====================
class Calculator {
public:
    int factor;

    __declspec(noinline) int fun(int byValue, int& byRef, int* byPtr) {
        std::cout << "VARIANT 4: in fun: " << byValue << " " << byRef << " " << *byPtr << "\n";
        byRef = byRef + byValue;
        *byPtr = *byPtr * this->factor;
        return byValue + byRef + *byPtr;
    }
};

__declspec(noinline) void runVariant4() {
    std::cout << "VARIANT 4\n";
    Calculator calc;
    calc.factor = 3;
    volatile int a = 10;
    int b = 20;
    int c = 30;
    int r = calc.fun(a, b, &c);
    std::cout << "VARIANT 4: r = " << r << ", b = " << b << ", c = " << c << "\n";
}

// ==================== ВАРИАНТ 5 ====================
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

// ==================== ВАРИАНТ 6 ====================
__declspec(noinline) void runVariant6() {
    std::cout << "VARIANT 6\n";

    // одномерный массив: объявление с инициализацией, запись, чтение
    volatile int line[3] = { 11, 22, 33 };
    line[1] = 99;
    volatile int v1 = line[2];
    std::cout << "VARIANT 6: 1D done, v1 = " << v1 << "\n";

    // двумерный массив: объявление с инициализацией, запись, чтение
    volatile int grid[2][2] = { { 5, 6 }, { 7, 8 } };
    grid[1][1] = 77;
    volatile int v2 = grid[0][1];
    std::cout << "VARIANT 6: 2D done, v2 = " << v2 << "\n";
}

// ==================== ВАРИАНТ 7 ====================
__declspec(noinline) void runVariant7() {
    std::cout << "VARIANT 7\n";
    volatile int i = 1;
    volatile int j = 2;

    // одномерный: выделение, запись, чтение, освобождение
    int* line = new int[4];
    line[i] = 55;
    volatile int v1 = line[i];
    delete[] line;
    std::cout << "VARIANT 7: 1D done, v1 = " << v1 << "\n";

    // двумерный: массив указателей на строки
    int** table = new int*[2];
    table[0] = new int[4];
    table[1] = new int[4];
    table[i][j] = 66;
    volatile int v2 = table[i][j];
    delete[] table[0];
    delete[] table[1];
    delete[] table;
    std::cout << "VARIANT 7: 2D done, v2 = " << v2 << "\n";
}

// ==================== ВАРИАНТ 8 ====================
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

// ==================== ВАРИАНТ 9 ====================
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

// ==================== ВАРИАНТ 10 ====================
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

// ==================== ВАРИАНТ 11 ====================
__declspec(noinline) void runVariant11() {
    std::cout << "VARIANT 11\n";
    volatile int a = 9, b = 4, c = 3;
    volatile double x = 2.5, y = 0.5, z = 4.0;

    volatile double result = (a + b) * (a - c) / c + (x + y) * (x - y) / z + std::log(x) + std::log(a);
    std::cout << "VARIANT 11: result = " << result << "\n";
}

// ==================== ВАРИАНТ 12 ====================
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

// ==================== ВАРИАНТ 13 ====================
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

int main() {
    std::cout << "ALL VARIANTS\n";
    runVariant1();
    runVariant2();
    runVariant3(77);
    runVariant4();
    runVariant5();
    runVariant6();
    runVariant7();
    runVariant8();
    runVariant9();
    runVariant10();
    runVariant11();
    runVariant12();
    runVariant13(1);
    runVariant13(2);
    runVariant13(3);
    return 0;
}
