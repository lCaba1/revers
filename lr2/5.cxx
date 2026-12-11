#include <iostream>

class C {
public:
    volatile int P = 2;

    C() = default;
    C(const volatile C& O) : P(O.P) {}
};

class c {
public:
    volatile int m(volatile C v, volatile C& r) volatile {
        volatile int n = 1 + v.P + r.P;
        return n;
    }
};

int main() {
    volatile C v;
    volatile C r;

    volatile int (c::* volatile M)(volatile C v, volatile C& r) volatile = &c::m;

    volatile c o;
    volatile int n = (o.*M)(v, r);
    std::cout << n << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
this$ = 8
C::C(void) PROC                                  ; C::C, COMDAT
        mov     DWORD PTR [rcx], 2
        mov     rax, rcx
        ret     0
C::C(void) ENDP                                  ; C::C

this$ = 8
O$ = 16
C::C(C const volatile &) PROC                                ; C::C, COMDAT
        mov     eax, DWORD PTR [rdx]
        mov     DWORD PTR [rcx], eax
        mov     rax, rcx
        ret     0
C::C(C const volatile &) ENDP                                ; C::C

this$ = 8
v$ = 16
n$ = 16
r$ = 24
int volatile c::m(C,C volatile &)volatile  PROC                      ; c::m, COMDAT
        mov     ecx, DWORD PTR [rdx]
        mov     eax, DWORD PTR [r8]
        inc     eax
        add     ecx, eax
        mov     DWORD PTR n$[rsp], ecx
        mov     eax, DWORD PTR n$[rsp]
        ret     0
int volatile c::m(C,C volatile &)volatile  ENDP                      ; c::m

v$ = 48
o$ = 48
r$ = 56
n$ = 64
$T1 = 64
M$ = 72
main    PROC                                            ; COMDAT
$LN13:
        sub     rsp, 40                             ; 00000028H
        mov     DWORD PTR v$[rsp], 2
        lea     rax, OFFSET FLAT:int volatile c::m(C,C volatile &)volatile  ; c::m
        mov     DWORD PTR r$[rsp], 2
        lea     r8, QWORD PTR r$[rsp]
        mov     QWORD PTR M$[rsp], rax
        lea     rdx, QWORD PTR $T1[rsp]
        mov     eax, DWORD PTR v$[rsp]
        lea     rcx, QWORD PTR o$[rsp]
        mov     DWORD PTR $T1[rsp], eax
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
        add     rsp, 40                             ; 00000028H
        ret     0
main    ENDP
*/