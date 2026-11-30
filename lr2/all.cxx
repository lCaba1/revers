#include <iostream>

void _1() {
    int i;

    i = 0;
    for (; i < 3; i++) {
        std::cout << i << ' ';
    }
    std::cout << '\n';

    i = 0;
    while (i < 3) {
        std::cout << i << ' ';
        i++;
    }
    std::cout << '\n';

    i = 0;
    do {
        std::cout << i << ' ';
        i++;
    } while (i < 3);
    std::cout << '\n';
}

void _2() {
    int n;
    std::cin >> n;

    n == 0 ? std::cout << "0\n" : std::cout << "!0\n";

    if (n > 0) {
        std::cout << ">0\n";
    } else if (n < 0) {
        std::cout << "<0\n";
    } else {
        std::cout << "0\n";
    }
}

void _3() {
    int s;
    std::cin >> s;

    switch (s) {
        case 1:
            std::cout << "1\n";
            break;
        case 2:
            std::cout << "2\n";
            break;
        case 3:
            std::cout << "3\n";
            break;
        default:
            std::cout << "!1\n";
            std::cout << "!2\n";
            std::cout << "!3\n";
            break;
    }
}

class c4 {
public:
    void m(char v, char& r, char* p) {
        std::cout << v << ' ' << r << ' ' << *p << '\n';
    }
};

void _4() {
    char v = 'v';
    char r = 'r';
    char p = 'p';

    c4 o4;
    o4.m(v, r, &p);
}

class c5 {
public:
    void m(std::string v, std::string& r) {
        std::cout << v << ' ' << r << '\n';
    }
};

void _5() {
    std::string v = "v";
    std::string r = "r";

    c5 o5;
    o5.m(v, r);
}

void _6() {
    int a[3] = {0};
    for (int i = 0; i < 3; i++) {
        a[i] = i;
        std::cout << a[i] << ' ';
    }
    std::cout << '\n';

    int m[3][3] = {0};
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            m[i][j] = i + j;
            std::cout << m[i][j] << ' ';
        }
        std::cout << '\n';
    }
}

void _7() {
    int* a = new int[3]{0};
    for (int i = 0; i < 3; i++) {
        a[i] = i;
        std::cout << a[i] << ' ';
    }
    std::cout << '\n';

    int (*m)[3] = new int[3][3]{0};
    for (int i = 0; i < 3; i++) {
        for (int j = 0; j < 3; j++) {
            m[i][j] = i + j;
            std::cout << m[i][j] << ' ';
        }
        std::cout << '\n';
    }

    delete[] a;
    delete[] m;
}

class c8 {
public:
    char p = 'p';
    char m() { return 'm'; }
};

void _8() {
    c8 o8;
    std::cout << o8.p << ' ' << o8.m() << '\n';
}

class c9 {
public:
    char p = 'p';
    char m() { return 'm'; }
};

c9 o9;

void _9() {
    std::cout << o9.p << ' ' << o9.m() << '\n';
}

class c10 {
public:
    char p = 'p';
    char m() { return 'm'; }
};

void _10() {
    c10* o10 = new c10();
    std::cout << o10->p << ' ' << o10->m() << '\n';
    delete o10;
}

void _11() {
    std::cout << log(1 + 2 - 3 * 4.0 / 5.0) << '\n';
}

void _12() {
    std::cout << sizeof(0) << '\n' << static_cast<double>(0) << ' ' << reinterpret_cast<double*>(0) << '\n';
}

void _13() {
    try {
        throw std::exception();
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
    }

    try {
        throw 404;
    } catch (...) {
        std::cerr << "...\n";
    }
}

int main () {
    _1();
    _2();
    _3();
    _4();
    _5();
    _6();
    _7();
    _8();
    _9();
    _10();
    _11();
    _12();
    _13();
}