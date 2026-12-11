#include <iostream>

class c {
public:
    volatile int p = 1;

    volatile int m(volatile int v, volatile int& r, volatile int* p) volatile {
        volatile int n = this->p + v + r + *p;
        return n;
    }
};

int main() {
    volatile int v = 1;
    volatile int r = 1;
    volatile int p = 1;

    volatile int (c::* volatile M)(volatile int, volatile int&, volatile int*) volatile = &c::m;

    volatile c o;
    volatile int n = (o.*M)(v, r, &p);
    std::cout << n << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
this$ = 8
v$ = 16
n$ = 16
r$ = 24
p$ = 32
int volatile c::m(int,int volatile &,int volatile *)volatile  PROC                     ; c::m, COMDAT
        mov     r8d, DWORD PTR [r8]
        mov     eax, DWORD PTR [r9]
        add     r8d, eax
        mov     ecx, DWORD PTR [rcx]
        mov     DWORD PTR [rsp+16], edx
        add     ecx, r8d
        mov     eax, DWORD PTR v$[rsp]
        add     ecx, eax
        mov     DWORD PTR n$[rsp], ecx
        mov     eax, DWORD PTR n$[rsp]
        ret     0
int volatile c::m(int,int volatile &,int volatile *)volatile  ENDP                     ; c::m

M$ = 32
v$ = 64
n$ = 64
p$ = 72
r$ = 80
o$ = 88
main    PROC                                            ; COMDAT
$LN8:
        sub     rsp, 56                             ; 00000038H
        mov     DWORD PTR v$[rsp], 1
        lea     rax, OFFSET FLAT:int volatile c::m(int,int volatile &,int volatile *)volatile  ; c::m
        mov     DWORD PTR r$[rsp], 1
        lea     r9, QWORD PTR p$[rsp]
        mov     DWORD PTR p$[rsp], 1
        lea     r8, QWORD PTR r$[rsp]
        mov     QWORD PTR M$[rsp], rax
        lea     rcx, QWORD PTR o$[rsp]
        mov     DWORD PTR o$[rsp], 1
        mov     edx, DWORD PTR v$[rsp]
        mov     rax, QWORD PTR M$[rsp]
        call    rax
        mov     DWORD PTR n$[rsp], eax
        mov     edx, DWORD PTR n$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 10
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        xor     eax, eax
        add     rsp, 56                             ; 00000038H
        ret     0
main    ENDP
*/