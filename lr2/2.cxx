#include <iostream>

int main() {
    volatile int n;

    n = 0;
    n != 0 ? n += 1 : n += 2;
    std::cout << n << ' ';

    n = 0;
    if (n < 0) {
        n += 1;
    } else if (n == 0) {
        n += 2;
    } else {
        n += 3;
    }
    std::cout << n << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
n$ = 48
main    PROC                                            ; COMDAT
$LN12:
        sub     rsp, 40                             ; 00000028H
        mov     DWORD PTR n$[rsp], 0
        mov     eax, DWORD PTR n$[rsp]
        test    eax, eax
        mov     eax, DWORD PTR n$[rsp]
        je      SHORT $LN7@main
        inc     eax
        jmp     SHORT $LN9@main
$LN7@main:
        add     eax, 2
$LN9@main:
        mov     DWORD PTR n$[rsp], eax
        mov     eax, DWORD PTR n$[rsp]
        mov     edx, DWORD PTR n$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR n$[rsp], 0
        mov     eax, DWORD PTR n$[rsp]
        test    eax, eax
        mov     eax, DWORD PTR n$[rsp]
        jns     SHORT $LN2@main
        inc     eax
        jmp     SHORT $LN10@main
$LN2@main:
        test    eax, eax
        mov     eax, DWORD PTR n$[rsp]
        jne     SHORT $LN4@main
        add     eax, 2
        jmp     SHORT $LN10@main
$LN4@main:
        add     eax, 3
$LN10@main:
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