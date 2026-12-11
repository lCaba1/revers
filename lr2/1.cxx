#include <iostream>

int main() {
    volatile int i;

    i = 0;
    for (; i < 1;) {
        i++;
    }
    std::cout << i << ' ';

    i = 0;
    while (i < 1) {
        i++;
    }
    std::cout << i << ' ';

    i = 0;
    do {
        i++;
    } while (i < 1);
    std::cout << i << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
i$ = 48
main    PROC                                            ; COMDAT
$LN26:
        sub     rsp, 40                             ; 00000028H
        mov     DWORD PTR i$[rsp], 0
        mov     eax, DWORD PTR i$[rsp]
        cmp     eax, 1
        jge     SHORT $LN3@main
        npad    11
$LL4@main:
        mov     eax, DWORD PTR i$[rsp]
        inc     eax
        mov     DWORD PTR i$[rsp], eax
        mov     eax, DWORD PTR i$[rsp]
        cmp     eax, 1
        jl      SHORT $LL4@main
$LN3@main:
        mov     edx, DWORD PTR i$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR i$[rsp], 0
        mov     eax, DWORD PTR i$[rsp]
        cmp     eax, 1
        jge     SHORT $LN6@main
        npad    1
$LL5@main:
        mov     eax, DWORD PTR i$[rsp]
        inc     eax
        mov     DWORD PTR i$[rsp], eax
        mov     eax, DWORD PTR i$[rsp]
        cmp     eax, 1
        jl      SHORT $LL5@main
$LN6@main:
        mov     edx, DWORD PTR i$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR i$[rsp], 0
        npad    10
$LL9@main:
        mov     eax, DWORD PTR i$[rsp]
        inc     eax
        mov     DWORD PTR i$[rsp], eax
        mov     eax, DWORD PTR i$[rsp]
        cmp     eax, 1
        jl      SHORT $LL9@main
        mov     edx, DWORD PTR i$[rsp]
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