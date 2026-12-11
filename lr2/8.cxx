#include <iostream>

volatile bool f = false;

class c {
public:
    volatile int p = 8;
    volatile int m() volatile { return this->p; }

    c() {
        std::cout << this->p << ' ';
    }
    ~c() {
        std::cout << this->p << '\n';
    }
};

int main() {
    volatile int (c::* volatile M)() volatile = &c::m;

    volatile c o;
    volatile int p = o.p;
    volatile int m = (o.*M)();
    std::cout << p << ' ' << m << ' ';
}

/*
# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
this$ = 8
int volatile c::m(void)volatile  PROC                                    ; c::m, COMDAT
        mov     eax, DWORD PTR [rcx]
        ret     0
int volatile c::m(void)volatile  ENDP                                    ; c::m

this$ = 48
c::c(void) PROC                                  ; c::c, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     DWORD PTR [rcx], 8
        mov     rbx, rcx
        mov     edx, DWORD PTR [rcx]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     rax, rbx
        add     rsp, 32                             ; 00000020H
        pop     rbx
        ret     0
c::c(void) ENDP                                  ; c::c

this$ = 48
c::~c(void) PROC                                  ; c::~c, COMDAT
$LN6:
        sub     rsp, 40                             ; 00000028H
        mov     edx, DWORD PTR [rcx]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 10
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        npad    1
        add     rsp, 40                             ; 00000028H
        ret     0
c::~c(void) ENDP                                  ; c::~c

o$ = 48
M$ = 56
m$ = 56
p$ = 64
main    PROC                                            ; COMDAT
$LN13:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        lea     rax, OFFSET FLAT:int volatile c::m(void)volatile   ; c::m
        mov     QWORD PTR M$[rsp], rax
        mov     DWORD PTR o$[rsp], 8
        mov     edx, DWORD PTR o$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        npad    1
        mov     eax, DWORD PTR o$[rsp]
        mov     DWORD PTR p$[rsp], eax
        mov     rax, QWORD PTR M$[rsp]
        lea     rcx, QWORD PTR o$[rsp]
        call    rax
        mov     DWORD PTR m$[rsp], eax
        mov     ebx, DWORD PTR m$[rsp]
        mov     edx, DWORD PTR p$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 32                                    ; 00000020H
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        npad    1
        mov     edx, DWORD PTR o$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     dl, 10
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char) ; std::operator<<<std::char_traits<char> >
        npad    1
        xor     eax, eax
        add     rsp, 32                             ; 00000020H
        pop     rbx
        ret     0
main    ENDP
*/