#include <iostream>

int main() {
    volatile int* volatile a = new volatile int[1]{1};
    a[0] = 7;
    volatile int a0 = a[0];
    std::cout << a0 << ' ';

    
    volatile int (*volatile m)[1] = new volatile int[1][1]{1};
    m[0][0] = 7;
    volatile int m00 = m[0][0];
    std::cout << m00 << '\n';

    delete[] a;
    delete[] m;
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
a0$ = 48
m00$ = 48
$T1 = 48
a$ = 56
m$ = 64
main    PROC                                            ; COMDAT
$LN8:
        sub     rsp, 40                             ; 00000028H
        mov     ecx, 4
        call    void * operator new[](unsigned __int64)               ; operator new[]
        test    rax, rax
        je      SHORT $LN4@main
        mov     DWORD PTR [rax], 1
$LN4@main:
        mov     QWORD PTR a$[rsp], rax
        mov     rax, QWORD PTR a$[rsp]
        mov     DWORD PTR [rax], 7
        mov     rax, QWORD PTR a$[rsp]
        mov     edx, DWORD PTR [rax]
        mov     DWORD PTR a0$[rsp], edx
        mov     edx, DWORD PTR a0$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     ecx, 4
        call    void * operator new[](unsigned __int64)               ; operator new[]
        test    rax, rax
        je      SHORT $LN6@main
        mov     DWORD PTR [rax], 1
$LN6@main:
        mov     QWORD PTR m$[rsp], rax
        mov     rax, QWORD PTR m$[rsp]
        mov     DWORD PTR [rax], 7
        mov     rax, QWORD PTR m$[rsp]
        mov     ecx, DWORD PTR [rax]
        mov     DWORD PTR m00$[rsp], ecx
        mov     edx, DWORD PTR m00$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 10
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     rax, QWORD PTR a$[rsp]
        mov     QWORD PTR $T1[rsp], rax
        mov     rcx, QWORD PTR $T1[rsp]
        call    void operator delete[](void *)                      ; operator delete[]
        mov     rcx, QWORD PTR m$[rsp]
        call    void operator delete[](void *)                      ; operator delete[]
        xor     eax, eax
        add     rsp, 40                             ; 00000028H
        ret     0
main    ENDP
*/