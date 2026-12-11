#include <iostream>

int main() {
    volatile int a[1] = {1};
    a[0] = 6;
    volatile int a0 = a[0];
    std::cout << a0 << ' ';

    volatile int m[1][1] = {1};
    m[0][0] = 6;
    volatile int m00 = m[0][0];
    std::cout << m00 << '\n';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
a$ = 48
a0$ = 48
m$ = 48
m00$ = 48
main    PROC                                            ; COMDAT
$LN4:
        sub     rsp, 40                             ; 00000028H
        mov     DWORD PTR a$[rsp], 1
        mov     DWORD PTR a$[rsp], 6
        mov     eax, DWORD PTR a$[rsp]
        mov     DWORD PTR a0$[rsp], eax
        mov     edx, DWORD PTR a0$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR m$[rsp], 1
        mov     DWORD PTR m$[rsp], 6
        mov     eax, DWORD PTR m$[rsp]
        mov     DWORD PTR m00$[rsp], eax
        mov     edx, DWORD PTR m00$[rsp]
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