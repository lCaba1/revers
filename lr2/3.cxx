#include <iostream>

int main() {
    volatile int s;

    s = 0;
    switch (s) {
        case 1:
            s += 1;
        case 2:
            s += 1;
            break;
        case 5:
            s -= 1;
        case 4:
            s -= 1;
            break;
        default:
            s = 3;
    }
    std::cout << s << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
s$ = 48
main    PROC                                            ; COMDAT
$LN12:
        sub     rsp, 40                             ; 00000028H
        mov     DWORD PTR s$[rsp], 0
        mov     ecx, DWORD PTR s$[rsp]
        sub     ecx, 1
        je      SHORT $LN4@main
        sub     ecx, 1
        je      SHORT $LN5@main
        sub     ecx, 2
        je      SHORT $LN7@main
        cmp     ecx, 1
        je      SHORT $LN6@main
        mov     DWORD PTR s$[rsp], 3
        jmp     SHORT $LN2@main
$LN6@main:
        mov     eax, DWORD PTR s$[rsp]
        dec     eax
        mov     DWORD PTR s$[rsp], eax
$LN7@main:
        mov     eax, DWORD PTR s$[rsp]
        dec     eax
        jmp     SHORT $LN10@main
$LN4@main:
        mov     eax, DWORD PTR s$[rsp]
        inc     eax
        mov     DWORD PTR s$[rsp], eax
$LN5@main:
        mov     eax, DWORD PTR s$[rsp]
        inc     eax
$LN10@main:
        mov     DWORD PTR s$[rsp], eax
$LN2@main:
        mov     edx, DWORD PTR s$[rsp]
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