# License: MSVC Proprietary
# The use of this compiler is only permitted for internal evaluation purposes and is otherwise governed by the MSVC License Agreement.
# See https://visualstudio.microsoft.com/license-terms/vs2022-ga-community/
GlobalObj globalObj DD 01H DUP (?)             ; globalObj
__real@4010000000000000 DQ 04010000000000000r   ; 4
__real@4004000000000000 DQ 04004000000000000r   ; 2.5
__real@3fe0000000000000 DQ 03fe0000000000000r   ; 0.5
`string' DB 'ALL VARIANTS', 0aH, 00H ; `string'
`string' DB 'VARIANT 13: '
        DB      'caught other type', 0aH, 00H             ; `string'
`string' DB 'VARIANT 13: caugh'
        DB      't double ', 00H                            ; `string'
`string' DB 'VARIANT 13: caught i'
        DB      'nt ', 00H                              ; `string'
`string' DB 'VARIANT 13: in try', 0aH, 00H ; `string'
`string' DB 'VARIANT 13: code = ', 00H ; `string'
`string' DB 'VARIANT 12: sizeof '
        DB      '= ', 00H                             ; `string'
`string' DB ', static_cast = ', 00H ; `string'
`string' DB ', reinterpret_cast ='
        DB      ' ', 00H                                    ; `string'
`string' DB 'VARIANT 12', 0aH, 00H ; `string'
`string' DB 'VARIANT 11: result '
        DB      '= ', 00H                             ; `string'
`string' DB 'VARIANT 11', 0aH, 00H ; `string'
`string' DB 'VARIANT 10: ', 00H ; `string'
`string' DB 'VARIANT 10', 0aH, 00H ; `string'
`string' DB 'VARIANT 10: destructo'
        DB      'r', 0aH, 00H                         ; `string'
`string' DB 'VARIANT 10: construc'
        DB      'tor', 0aH, 00H                   ; `string'
`string' DB 'VARIANT 9: ', 00H ; `string'
`string' DB 'VARIANT 9', 0aH, 00H ; `string'
`string' DB 'VARIANT '
        DB      '9: destructor (after main)', 0aH, 00H      ; `string'
`string' DB 'VARIANT '
        DB      '9: constructor (before main)', 0aH, 00H    ; `string'
`string' DB 'VARIANT 8: after sco'
        DB      'pe', 0aH, 00H                          ; `string'
`string' DB 'VARIANT 8: ', 00H ; `string'
`string' DB 'VARIANT 8', 0aH, 00H ; `string'
`string' DB 'VARIANT 8: destructor', 0aH
        DB      00H                               ; `string'
`string' DB 'VARIANT 8: constructo'
        DB      'r', 0aH, 00H                         ; `string'
`string' DB 'VARIANT 7: 2D'
        DB      ' done, v2 = ', 00H               ; `string'
`string' DB 'VARIANT 7: 1'
        DB      'D done, v1 = ', 00H                                ; `string'
`string' DB 'VARIANT 7', 0aH, 00H ; `string'
`string' DB 'VARIANT 6: 2'
        DB      'D done, v2 = ', 00H                                ; `string'
`string' DB 'VARIANT 6: 1'
        DB      'D done, v1 = ', 00H                                ; `string'
`string' DB 'VARIANT 6', 0aH, 00H ; `string'
`string' DB 'VARIANT 5: r.w = ', 00H ; `string'
`string' DB ', b.w = ', 00H   ; `string'
`string' DB ', c.w = ', 00H   ; `string'
`string' DB 'VARIANT 5', 0aH, 00H ; `string'
`string' DB 'VARIANT 5: in combi'
        DB      'ne: ', 00H                       ; `string'
`string' DB 'VARIANT 4: r = ', 00H ; `string'
`string' DB ', b = ', 00H        ; `string'
`string' DB ', c = ', 00H        ; `string'
`string' DB 'VARIANT 4', 0aH, 00H ; `string'
`string' DB 'VARIANT 4: in fun: ', 00H ; `string'
`string' DB ' ', 00H                        ; `string'
`string' DB 'VARIANT 3: code = ', 00H ; `string'
`string' DB ', result = ', 00H ; `string'
`string' DB 'VARIANT 3', 0aH, 00H ; `string'
`string' DB 'VARIANT 2: if c'
        DB      'hain done: ', 00H                      ; `string'
`string' DB 'VARIANT '
        DB      '2: ternary done, t = ', 00H                        ; `string'
`string' DB 'VARIANT 2', 0aH, 00H ; `string'
`string' DB 'VARIANT 1: total = ', 00H ; `string'
`string' DB 0aH, 00H                        ; `string'
`string' DB 'VARIANT 1: do-whi'
        DB      'le done', 0aH, 00H               ; `string'
`string' DB 'VARIANT 1: while done'
        DB      0aH, 00H                                    ; `string'
`string' DB 'VARIANT 1: for done', 0aH
        DB      00H                               ; `string'
`string' DB 'VARIANT 1', 0aH, 00H ; `string'

total$ = 48
i$1 = 56
w$ = 56
d$ = 56
void runVariant1(void) PROC                                ; runVariant1, COMDAT
$LN30:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        xor     ebx, ebx
        mov     DWORD PTR total$[rsp], ebx
        mov     DWORD PTR i$1[rsp], ebx
        mov     eax, DWORD PTR i$1[rsp]
        cmp     eax, 4
        jge     SHORT $LN3@runVariant
        npad    4
$LL4@runVariant:
        mov     eax, DWORD PTR total$[rsp]
        add     eax, 2
        mov     DWORD PTR total$[rsp], eax
        mov     eax, DWORD PTR i$1[rsp]
        inc     eax
        mov     DWORD PTR i$1[rsp], eax
        mov     eax, DWORD PTR i$1[rsp]
        cmp     eax, 4
        jl      SHORT $LL4@runVariant
$LN3@runVariant:
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR w$[rsp], 10
        mov     eax, DWORD PTR w$[rsp]
        cmp     eax, 6
        jle     SHORT $LN6@runVariant
$LL5@runVariant:
        mov     ecx, DWORD PTR w$[rsp]
        mov     eax, DWORD PTR total$[rsp]
        add     ecx, eax
        mov     DWORD PTR total$[rsp], ecx
        mov     eax, DWORD PTR w$[rsp]
        dec     eax
        mov     DWORD PTR w$[rsp], eax
        mov     eax, DWORD PTR w$[rsp]
        cmp     eax, 6
        jg      SHORT $LL5@runVariant
$LN6@runVariant:
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR d$[rsp], ebx
        npad    6
$LL9@runVariant:
        mov     eax, DWORD PTR total$[rsp]
        add     eax, 3
        mov     DWORD PTR total$[rsp], eax
        mov     eax, DWORD PTR d$[rsp]
        inc     eax
        mov     DWORD PTR d$[rsp], eax
        mov     eax, DWORD PTR d$[rsp]
        cmp     eax, 3
        jl      SHORT $LL9@runVariant
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     ebx, DWORD PTR total$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        add     rsp, 32                             ; 00000020H
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant1(void) ENDP                                ; runVariant1

resElseIf1$ = 32
resIf$ = 36
n$ = 96
t$ = 96
score$ = 96
level$ = 104
resElse$ = 112
resElseIf2$ = 120
void runVariant2(void) PROC                                ; runVariant2, COMDAT
$LN18:
        push    rbx
        push    rbp
        push    rsi
        push    rdi
        sub     rsp, 56                             ; 00000038H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR n$[rsp], -5
        mov     eax, DWORD PTR n$[rsp]
        test    eax, eax
        mov     eax, DWORD PTR n$[rsp]
        js      SHORT $LN9@runVariant
        add     eax, 100                      ; 00000064H
        jmp     SHORT $LN10@runVariant
$LN9@runVariant:
        sub     eax, 100                      ; 00000064H
$LN10@runVariant:
        mov     DWORD PTR t$[rsp], eax
        lea     rdx, OFFSET FLAT:`string'
        mov     ebx, DWORD PTR t$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        xor     eax, eax
        mov     DWORD PTR score$[rsp], 62   ; 0000003eH
        mov     DWORD PTR level$[rsp], 7
        mov     DWORD PTR resIf$[rsp], eax
        mov     DWORD PTR resElseIf1$[rsp], eax
        mov     DWORD PTR resElseIf2$[rsp], eax
        mov     DWORD PTR resElse$[rsp], eax
        mov     eax, DWORD PTR score$[rsp]
        cmp     eax, 90                             ; 0000005aH
        jle     SHORT $LN2@runVariant
        mov     eax, DWORD PTR level$[rsp]
        cmp     eax, 5
        jle     SHORT $LN2@runVariant
        mov     DWORD PTR resIf$[rsp], 1
        jmp     SHORT $LN7@runVariant
$LN2@runVariant:
        mov     eax, DWORD PTR score$[rsp]
        cmp     eax, 60                             ; 0000003cH
        jle     SHORT $LN4@runVariant
        mov     eax, DWORD PTR level$[rsp]
        cmp     eax, 5
        jle     SHORT $LN4@runVariant
        mov     DWORD PTR resElseIf1$[rsp], 2
        jmp     SHORT $LN7@runVariant
$LN4@runVariant:
        mov     eax, DWORD PTR score$[rsp]
        cmp     eax, 30
        jle     SHORT $LN6@runVariant
        mov     DWORD PTR resElseIf2$[rsp], 3
        jmp     SHORT $LN7@runVariant
$LN6@runVariant:
        mov     DWORD PTR resElse$[rsp], 4
$LN7@runVariant:
        mov     ebp, DWORD PTR resElse$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     esi, DWORD PTR resElseIf2$[rsp]
        mov     edi, DWORD PTR resElseIf1$[rsp]
        mov     ebx, DWORD PTR resIf$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     edx, esi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        mov     edx, ebp
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        add     rsp, 56                             ; 00000038H
        pop     rdi
        pop     rsi
        pop     rbp
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant2(void) ENDP                                ; runVariant2

code$ = 48
result$ = 56
void runVariant3(int) PROC                         ; runVariant3, COMDAT
$LN15:
        mov     QWORD PTR [rsp+24], rbx
        mov     DWORD PTR [rsp+8], ecx
        push    rdi
        sub     rsp, 32                             ; 00000020H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR result$[rsp], 0
        mov     eax, DWORD PTR code$[rsp]
        cmp     eax, 5
        je      SHORT $LN4@runVariant
        cmp     eax, 20
        je      SHORT $LN5@runVariant
        cmp     eax, 77                             ; 0000004dH
        je      SHORT $LN6@runVariant
        cmp     eax, 300                      ; 0000012cH
        je      SHORT $LN7@runVariant
        mov     DWORD PTR result$[rsp], -1
        jmp     SHORT $LN2@runVariant
$LN6@runVariant:
        mov     DWORD PTR result$[rsp], 770             ; 00000302H
$LN7@runVariant:
        mov     eax, DWORD PTR result$[rsp]
        add     eax, 3000               ; 00000bb8H
        mov     DWORD PTR result$[rsp], eax
        jmp     SHORT $LN2@runVariant
$LN5@runVariant:
        mov     DWORD PTR result$[rsp], 200             ; 000000c8H
        jmp     SHORT $LN2@runVariant
$LN4@runVariant:
        mov     DWORD PTR result$[rsp], 50                ; 00000032H
$LN2@runVariant:
        mov     edi, DWORD PTR result$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     ebx, DWORD PTR code$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        mov     rbx, QWORD PTR [rsp+64]
        add     rsp, 32                             ; 00000020H
        pop     rdi
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant3(int) ENDP                         ; runVariant3

this$ = 96
byValue$ = 104
byRef$ = 112
byPtr$ = 120
int Calculator::fun(int,int &,int *) PROC              ; Calculator::fun, COMDAT
$LN4:
        push    rbx
        push    rbp
        push    rsi
        push    rdi
        push    r14
        push    r15
        sub     rsp, 40                             ; 00000028H
        mov     edi, DWORD PTR [r9]
        mov     ebp, edx
        mov     ebx, DWORD PTR [r8]
        lea     rdx, OFFSET FLAT:`string'
        mov     rsi, rcx
        mov     r14, r9
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        mov     r15, r8
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebp
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        add     DWORD PTR [r15], ebp
        mov     ecx, DWORD PTR [r14]
        imul    ecx, DWORD PTR [rsi]
        mov     DWORD PTR [r14], ecx
        mov     eax, DWORD PTR [r15]
        add     eax, ecx
        add     eax, ebp
        add     rsp, 40                             ; 00000028H
        pop     r15
        pop     r14
        pop     rdi
        pop     rsi
        pop     rbp
        pop     rbx
        ret     0
int Calculator::fun(int,int &,int *) ENDP              ; Calculator::fun

b$ = 48
c$ = 56
a$ = 64
calc$ = 72
void runVariant4(void) PROC                                ; runVariant4, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR a$[rsp], 10
        lea     r9, QWORD PTR c$[rsp]
        mov     edx, DWORD PTR a$[rsp]
        lea     r8, QWORD PTR b$[rsp]
        lea     rcx, QWORD PTR calc$[rsp]
        mov     DWORD PTR calc$[rsp], 3
        mov     DWORD PTR b$[rsp], 20
        mov     DWORD PTR c$[rsp], 30
        call    int Calculator::fun(int,int &,int *)       ; Calculator::fun
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        mov     ebx, eax
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, DWORD PTR b$[rsp]
        mov     rcx, rax
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, DWORD PTR c$[rsp]
        mov     rcx, rax
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        add     rsp, 32                             ; 00000020H
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant4(void) ENDP                                ; runVariant4

this$ = 8
width$ = 16
height$ = 24
depth$ = 32
Box::Box(int,int,int) PROC                       ; Box::Box, COMDAT
        mov     DWORD PTR [rcx], edx
        mov     rax, rcx
        mov     DWORD PTR [rcx+4], r8d
        mov     DWORD PTR [rcx+8], r9d
        ret     0
Box::Box(int,int,int) ENDP                       ; Box::Box

this$ = 96
__$ReturnUdt$ = 104
other$ = 112
target$ = 120
Box Box::combine(Box,Box &) PROC       ; Box::combine, COMDAT
$LN4:
        push    rbx
        push    rbp
        push    rsi
        push    rdi
        push    r14
        push    r15
        sub     rsp, 40                             ; 00000028H
        mov     edi, DWORD PTR [r8]
        mov     rbp, rdx
        mov     ebx, DWORD PTR [r9]
        lea     rdx, OFFSET FLAT:`string'
        mov     r14, rcx
        mov     r15, r9
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        mov     rsi, r8
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     r9d, DWORD PTR [rsi+8]
        mov     rcx, rbp
        mov     r8d, DWORD PTR [rsi+4]
        mov     edx, DWORD PTR [r14]
        add     r9d, DWORD PTR [r14+8]
        add     edx, edi
        add     r8d, DWORD PTR [r14+4]
        call    Box::Box(int,int,int)                  ; Box::Box
        xor     eax, eax
        mov     QWORD PTR [r15], rax
        mov     DWORD PTR [r15+8], eax
        mov     rax, rbp
        add     rsp, 40                             ; 00000028H
        pop     r15
        pop     r14
        pop     rdi
        pop     rsi
        pop     rbp
        pop     rbx
        ret     0
Box Box::combine(Box,Box &) ENDP       ; Box::combine

b$ = 32
r$ = 32
$T1 = 48
c$ = 64
a$ = 80
void runVariant5(void) PROC                                ; runVariant5, COMDAT
$LN4:
        sub     rsp, 120                      ; 00000078H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        movaps  XMMWORD PTR [rsp+96], xmm6
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, 1
        lea     rcx, QWORD PTR a$[rsp]
        mov     r9d, 3
        mov     r8d, 2
        call    Box::Box(int,int,int)                  ; Box::Box
        mov     edx, 10
        lea     rcx, QWORD PTR b$[rsp]
        mov     r9d, 30
        mov     r8d, 20
        call    Box::Box(int,int,int)                  ; Box::Box
        mov     edx, 100                      ; 00000064H
        lea     rcx, QWORD PTR c$[rsp]
        mov     r9d, 300                      ; 0000012cH
        mov     r8d, 200                      ; 000000c8H
        call    Box::Box(int,int,int)                  ; Box::Box
        movsd   xmm6, QWORD PTR b$[rsp]
        lea     r9, QWORD PTR c$[rsp]
        mov     eax, DWORD PTR b$[rsp+8]
        lea     r8, QWORD PTR $T1[rsp]
        lea     rdx, QWORD PTR r$[rsp]
        movsd   QWORD PTR $T1[rsp], xmm6
        lea     rcx, QWORD PTR a$[rsp]
        mov     DWORD PTR $T1[rsp+8], eax
        call    Box Box::combine(Box,Box &)      ; Box::combine
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, DWORD PTR r$[rsp]
        mov     rcx, rax
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        movd    edx, xmm6
        mov     rcx, rax
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, DWORD PTR c$[rsp]
        mov     rcx, rax
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        movaps  xmm6, XMMWORD PTR [rsp+96]
        add     rsp, 120                      ; 00000078H
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant5(void) ENDP                                ; runVariant5

line$ = 32
grid$ = 32
v1$ = 64
v2$ = 64
void runVariant6(void) PROC                                ; runVariant6, COMDAT
$LN4:
        push    rbx
        sub     rsp, 48                             ; 00000030H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR line$[rsp], 11
        lea     rdx, OFFSET FLAT:`string'
        mov     DWORD PTR line$[rsp+4], 22
        mov     DWORD PTR line$[rsp+8], 33                ; 00000021H
        mov     DWORD PTR line$[rsp+4], 99                ; 00000063H
        mov     eax, DWORD PTR line$[rsp+8]
        mov     DWORD PTR v1$[rsp], eax
        mov     ebx, DWORD PTR v1$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     DWORD PTR grid$[rsp], 5
        lea     rdx, OFFSET FLAT:`string'
        mov     DWORD PTR grid$[rsp+4], 6
        mov     DWORD PTR grid$[rsp+8], 7
        mov     DWORD PTR grid$[rsp+12], 8
        mov     DWORD PTR grid$[rsp+12], 77             ; 0000004dH
        mov     eax, DWORD PTR grid$[rsp+4]
        mov     DWORD PTR v2$[rsp], eax
        mov     ebx, DWORD PTR v2$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        add     rsp, 48                             ; 00000030H
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant6(void) ENDP                                ; runVariant6

i$ = 48
v2$ = 48
j$ = 56
v1$ = 64
void runVariant7(void) PROC                                ; runVariant7, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     ecx, 16
        mov     DWORD PTR i$[rsp], 1
        mov     DWORD PTR j$[rsp], 2
        call    void * operator new[](unsigned __int64)               ; operator new[]
        movsxd  rcx, DWORD PTR i$[rsp]
        mov     DWORD PTR [rax+rcx*4], 55   ; 00000037H
        movsxd  rcx, DWORD PTR i$[rsp]
        mov     ecx, DWORD PTR [rax+rcx*4]
        mov     DWORD PTR v1$[rsp], ecx
        mov     rcx, rax
        call    void operator delete[](void *)                      ; operator delete[]
        mov     ebx, DWORD PTR v1$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     ecx, 16
        call    void * operator new[](unsigned __int64)               ; operator new[]
        mov     ecx, 16
        mov     rbx, rax
        call    void * operator new[](unsigned __int64)               ; operator new[]
        mov     ecx, 16
        mov     QWORD PTR [rbx], rax
        call    void * operator new[](unsigned __int64)               ; operator new[]
        movsxd  rcx, DWORD PTR i$[rsp]
        movsxd  rdx, DWORD PTR j$[rsp]
        mov     QWORD PTR [rbx+8], rax
        movsxd  rax, DWORD PTR i$[rsp]
        mov     rcx, QWORD PTR [rbx+rcx*8]
        mov     DWORD PTR [rcx+rdx*4], 66   ; 00000042H
        movsxd  rcx, DWORD PTR j$[rsp]
        mov     rax, QWORD PTR [rbx+rax*8]
        mov     ecx, DWORD PTR [rax+rcx*4]
        mov     DWORD PTR v2$[rsp], ecx
        mov     rcx, QWORD PTR [rbx]
        call    void operator delete[](void *)                      ; operator delete[]
        mov     rcx, QWORD PTR [rbx+8]
        call    void operator delete[](void *)                      ; operator delete[]
        mov     rcx, rbx
        call    void operator delete[](void *)                      ; operator delete[]
        mov     ebx, DWORD PTR v2$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        add     rsp, 32                             ; 00000020H
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant7(void) ENDP                                ; runVariant7

this$ = 48
StackObj::StackObj(void) PROC                         ; StackObj::StackObj, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rbx, rcx
        mov     DWORD PTR [rcx], 0
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rax, rbx
        add     rsp, 32                             ; 00000020H
        pop     rbx
        ret     0
StackObj::StackObj(void) ENDP                         ; StackObj::StackObj

this$ = 48
StackObj::~StackObj(void) PROC                         ; StackObj::~StackObj, COMDAT
$LN6:
        sub     rsp, 40                             ; 00000028H
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        npad    1
        add     rsp, 40                             ; 00000028H
        ret     0
StackObj::~StackObj(void) ENDP                         ; StackObj::~StackObj

this$ = 8
v$ = 16
void StackObj::setValue(int) PROC                 ; StackObj::setValue, COMDAT
        mov     DWORD PTR [rcx], edx
        ret     0
void StackObj::setValue(int) ENDP                 ; StackObj::setValue

this$ = 8
int StackObj::getValue(void)const  PROC                        ; StackObj::getValue, COMDAT
        mov     eax, DWORD PTR [rcx]
        ret     0
int StackObj::getValue(void)const  ENDP                        ; StackObj::getValue

obj$1 = 48
viaMethod$2 = 56
viaProperty$3 = 64
void runVariant8(void) PROC                                ; runVariant8, COMDAT
$LN6:
        mov     QWORD PTR [rsp+32], rbx
        push    rdi
        sub     rsp, 32                             ; 00000020H
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        lea     rcx, QWORD PTR obj$1[rsp]
        call    StackObj::StackObj(void)                    ; StackObj::StackObj
        npad    1
        mov     edx, 5
        lea     rcx, QWORD PTR obj$1[rsp]
        call    void StackObj::setValue(int)            ; StackObj::setValue
        mov     eax, DWORD PTR obj$1[rsp]
        mov     DWORD PTR viaProperty$3[rsp], eax
        lea     rcx, QWORD PTR obj$1[rsp]
        call    int StackObj::getValue(void)const        ; StackObj::getValue
        mov     DWORD PTR viaMethod$2[rsp], eax
        mov     edi, DWORD PTR viaMethod$2[rsp]
        mov     ebx, DWORD PTR viaProperty$3[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        npad    1
        lea     rcx, QWORD PTR obj$1[rsp]
        call    StackObj::~StackObj(void)                    ; StackObj::~StackObj
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        mov     rbx, QWORD PTR [rsp+72]
        add     rsp, 32                             ; 00000020H
        pop     rdi
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant8(void) ENDP                                ; runVariant8

this$ = 48
GlobalObj::GlobalObj(void) PROC                          ; GlobalObj::GlobalObj, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rbx, rcx
        mov     DWORD PTR [rcx], 0
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rax, rbx
        add     rsp, 32                             ; 00000020H
        pop     rbx
        ret     0
GlobalObj::GlobalObj(void) ENDP                          ; GlobalObj::GlobalObj

this$ = 48
GlobalObj::~GlobalObj(void) PROC                          ; GlobalObj::~GlobalObj, COMDAT
$LN6:
        sub     rsp, 40                             ; 00000028H
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        npad    1
        add     rsp, 40                             ; 00000028H
        ret     0
GlobalObj::~GlobalObj(void) ENDP                          ; GlobalObj::~GlobalObj

this$ = 8
v$ = 16
void GlobalObj::setValue(int) PROC                  ; GlobalObj::setValue, COMDAT
        mov     DWORD PTR [rcx], edx
        ret     0
void GlobalObj::setValue(int) ENDP                  ; GlobalObj::setValue

this$ = 8
int GlobalObj::getValue(void)const  PROC                 ; GlobalObj::getValue, COMDAT
        mov     eax, DWORD PTR [rcx]
        ret     0
int GlobalObj::getValue(void)const  ENDP                 ; GlobalObj::getValue

viaMethod$ = 48
viaProperty$ = 56
void runVariant9(void) PROC                                ; runVariant9, COMDAT
$LN4:
        mov     QWORD PTR [rsp+24], rbx
        push    rdi
        sub     rsp, 32                             ; 00000020H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     edx, 8
        lea     rcx, OFFSET FLAT:GlobalObj globalObj ; globalObj
        call    void GlobalObj::setValue(int)         ; GlobalObj::setValue
        mov     eax, DWORD PTR GlobalObj globalObj ; globalObj
        lea     rcx, OFFSET FLAT:GlobalObj globalObj ; globalObj
        mov     DWORD PTR viaProperty$[rsp], eax
        call    int GlobalObj::getValue(void)const             ; GlobalObj::getValue
        mov     DWORD PTR viaMethod$[rsp], eax
        lea     rdx, OFFSET FLAT:`string'
        mov     edi, DWORD PTR viaMethod$[rsp]
        mov     ebx, DWORD PTR viaProperty$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        mov     rbx, QWORD PTR [rsp+64]
        add     rsp, 32                             ; 00000020H
        pop     rdi
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant9(void) ENDP                                ; runVariant9

this$ = 48
HeapObj::HeapObj(void) PROC                                ; HeapObj::HeapObj, COMDAT
$LN4:
        push    rbx
        sub     rsp, 32                             ; 00000020H
        mov     rbx, rcx
        mov     DWORD PTR [rcx], 0
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rax, rbx
        add     rsp, 32                             ; 00000020H
        pop     rbx
        ret     0
HeapObj::HeapObj(void) ENDP                                ; HeapObj::HeapObj

this$ = 48
HeapObj::~HeapObj(void) PROC                                ; HeapObj::~HeapObj, COMDAT
$LN6:
        sub     rsp, 40                             ; 00000028H
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        npad    1
        add     rsp, 40                             ; 00000028H
        ret     0
HeapObj::~HeapObj(void) ENDP                                ; HeapObj::~HeapObj

this$ = 8
v$ = 16
void HeapObj::setValue(int) PROC                        ; HeapObj::setValue, COMDAT
        mov     DWORD PTR [rcx], edx
        ret     0
void HeapObj::setValue(int) ENDP                        ; HeapObj::setValue

this$ = 8
int HeapObj::getValue(void)const  PROC               ; HeapObj::getValue, COMDAT
        mov     eax, DWORD PTR [rcx]
        ret     0
int HeapObj::getValue(void)const  ENDP               ; HeapObj::getValue

$T1 = 48
viaMethod$ = 48
viaProperty$ = 56
void runVariant10(void) PROC                         ; runVariant10, COMDAT
$LN14:
        mov     QWORD PTR [rsp+24], rbx
        push    rdi
        sub     rsp, 32                             ; 00000020H
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     ecx, 4
        call    void * operator new(unsigned __int64)                      ; operator new
        mov     QWORD PTR $T1[rsp], rax
        test    rax, rax
        je      SHORT $LN3@runVariant
        mov     rcx, rax
        call    HeapObj::HeapObj(void)           ; HeapObj::HeapObj
        mov     rbx, rax
        jmp     SHORT $LN4@runVariant
$LN3@runVariant:
        xor     ebx, ebx
$LN4@runVariant:
        mov     edx, 9
        mov     rcx, rbx
        call    void HeapObj::setValue(int)       ; HeapObj::setValue
        mov     eax, DWORD PTR [rbx]
        mov     DWORD PTR viaProperty$[rsp], eax
        mov     rcx, rbx
        call    int HeapObj::getValue(void)const           ; HeapObj::getValue
        mov     DWORD PTR viaMethod$[rsp], eax
        mov     rcx, rbx
        call    HeapObj::~HeapObj(void)           ; HeapObj::~HeapObj
        mov     edx, 4
        mov     rcx, rbx
        call    void operator delete(void *,unsigned __int64)               ; operator delete
        mov     edi, DWORD PTR viaMethod$[rsp]
        mov     ebx, DWORD PTR viaProperty$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, edi
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        mov     rbx, QWORD PTR [rsp+64]
        add     rsp, 32                             ; 00000020H
        pop     rdi
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant10(void) ENDP                         ; runVariant10

y$ = 32
z$ = 40
a$ = 80
result$ = 80
c$ = 88
b$ = 96
x$ = 104
void runVariant11(void) PROC                         ; runVariant11, COMDAT
$LN8:
        sub     rsp, 72                             ; 00000048H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        movaps  XMMWORD PTR [rsp+48], xmm6
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        movsd   xmm0, QWORD PTR __real@4004000000000000
        movsd   xmm1, QWORD PTR __real@3fe0000000000000
        mov     DWORD PTR a$[rsp], 9
        mov     DWORD PTR b$[rsp], 4
        mov     DWORD PTR c$[rsp], 3
        movsd   QWORD PTR x$[rsp], xmm0
        movsd   xmm0, QWORD PTR __real@4010000000000000
        movsd   QWORD PTR y$[rsp], xmm1
        movsd   QWORD PTR z$[rsp], xmm0
        movd    xmm0, DWORD PTR a$[rsp]
        cvtdq2pd xmm0, xmm0
        call    log
        movaps  xmm6, xmm0
        movsd   xmm0, QWORD PTR x$[rsp]
        call    log
        mov     ecx, DWORD PTR c$[rsp]
        movaps  xmm4, xmm0
        mov     eax, DWORD PTR a$[rsp]
        mov     edx, DWORD PTR b$[rsp]
        sub     eax, ecx
        mov     ecx, DWORD PTR a$[rsp]
        add     edx, ecx
        mov     ecx, DWORD PTR c$[rsp]
        movsd   xmm2, QWORD PTR x$[rsp]
        movsd   xmm0, QWORD PTR y$[rsp]
        movsd   xmm1, QWORD PTR y$[rsp]
        subsd   xmm2, xmm0
        movsd   xmm0, QWORD PTR x$[rsp]
        imul    eax, edx
        addsd   xmm1, xmm0
        movsd   xmm0, QWORD PTR z$[rsp]
        cdq
        mulsd   xmm2, xmm1
        idiv    ecx
        divsd   xmm2, xmm0
        lea     rdx, OFFSET FLAT:`string'
        movd    xmm3, eax
        cvtdq2pd xmm3, xmm3
        addsd   xmm3, xmm2
        addsd   xmm4, xmm3
        addsd   xmm4, xmm6
        movsd   QWORD PTR result$[rsp], xmm4
        movsd   xmm6, QWORD PTR result$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        movaps  xmm1, xmm6
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(double)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        movaps  xmm6, XMMWORD PTR [rsp+48]
        add     rsp, 72                             ; 00000048H
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant11(void) ENDP                         ; runVariant11

whole$ = 80
reinterpreted$ = 80
raw$ = 88
converted$ = 96
packetSize$ = 104
void runVariant12(void) PROC                         ; runVariant12, COMDAT
$LN4:
        push    rbx
        sub     rsp, 64                             ; 00000040H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        movaps  XMMWORD PTR [rsp+48], xmm6
        movaps  XMMWORD PTR [rsp+32], xmm7
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     QWORD PTR packetSize$[rsp], 24
        lea     rdx, OFFSET FLAT:`string'
        mov     DWORD PTR whole$[rsp], 42   ; 0000002aH
        mov     rax, 4614253070214989087      ; 40091eb851eb851fH
        mov     QWORD PTR raw$[rsp], rax
        movd    xmm0, DWORD PTR whole$[rsp]
        cvtdq2pd xmm0, xmm0
        movsd   QWORD PTR converted$[rsp], xmm0
        movsd   xmm1, QWORD PTR raw$[rsp]
        movsd   QWORD PTR reinterpreted$[rsp], xmm1
        movsd   xmm7, QWORD PTR reinterpreted$[rsp]
        movsd   xmm6, QWORD PTR converted$[rsp]
        mov     rbx, QWORD PTR packetSize$[rsp]
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     rdx, rbx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(unsigned __int64)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        movaps  xmm1, xmm6
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(double)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        movaps  xmm1, xmm7
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(double)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        movaps  xmm6, XMMWORD PTR [rsp+48]
        movaps  xmm7, XMMWORD PTR [rsp+32]
        add     rsp, 64                             ; 00000040H
        pop     rbx
        jmp     std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
void runVariant12(void) ENDP                         ; runVariant12

code$ = 48
$T1 = 48
$T2 = 48
$T3 = 56
void thrower(int) PROC                             ; thrower, COMDAT
$LN6:
        mov     DWORD PTR [rsp+8], ecx
        sub     rsp, 40                             ; 00000028H
        mov     eax, DWORD PTR code$[rsp]
        cmp     eax, 1
        jne     SHORT $LN2@thrower
        lea     rdx, OFFSET FLAT:_TI1H
        mov     DWORD PTR $T1[rsp], 7
        lea     rcx, QWORD PTR $T1[rsp]
        call    _CxxThrowException
        int     3
$LN2@thrower:
        mov     eax, DWORD PTR code$[rsp]
        cmp     eax, 2
        jne     SHORT $LN3@thrower
        movsd   xmm0, QWORD PTR __real@4004000000000000
        lea     rdx, OFFSET FLAT:_TI1N
        lea     rcx, QWORD PTR $T3[rsp]
        movsd   QWORD PTR $T3[rsp], xmm0
        call    _CxxThrowException
        int     3
$LN3@thrower:
        lea     rdx, OFFSET FLAT:_TI1D
        mov     BYTE PTR $T2[rsp], 120                    ; 00000078H
        lea     rcx, QWORD PTR $T2[rsp]
        call    _CxxThrowException
        int     3
$LN5@thrower:
void thrower(int) ENDP                             ; thrower

e$1 = 32
e$2 = 40
code$ = 64
void runVariant13(int) PROC                          ; runVariant13, COMDAT
$LN19:
        mov     DWORD PTR [rsp+8], ecx
        push    rbx
        sub     rsp, 48                             ; 00000030H
        mov     ebx, DWORD PTR code$[rsp]
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     rcx, rax
        mov     edx, ebx
        call    QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > & std::basic_ostream<char,std::char_traits<char> >::operator<<(int)
        mov     rcx, rax
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        npad    1
        lea     rdx, OFFSET FLAT:`string'
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        mov     ecx, DWORD PTR code$[rsp]
        call    void thrower(int)                        ; thrower
        npad    1
$LN13@runVariant:
        add     rsp, 48                             ; 00000030H
        pop     rbx
        ret     0
$LN11@runVariant:
        jmp     SHORT $LN13@runVariant
$LN14@runVariant:
void runVariant13(int) ENDP                          ; runVariant13

main    PROC                                            ; COMDAT
$LN4:
        sub     rsp, 40                             ; 00000028H
        mov     rcx, QWORD PTR __imp_std::basic_ostream<char,std::char_traits<char> > std::cout
        lea     rdx, OFFSET FLAT:`string'
        call    std::basic_ostream<char,std::char_traits<char> > & std::operator<<<std::char_traits<char> >(std::basic_ostream<char,std::char_traits<char> > &,char const *) ; std::operator<<<std::char_traits<char> >
        call    void runVariant1(void)           ; runVariant1
        call    void runVariant2(void)           ; runVariant2
        mov     ecx, 77                             ; 0000004dH
        call    void runVariant3(int)                    ; runVariant3
        call    void runVariant4(void)           ; runVariant4
        call    void runVariant5(void)           ; runVariant5
        call    void runVariant6(void)           ; runVariant6
        call    void runVariant7(void)           ; runVariant7
        call    void runVariant8(void)           ; runVariant8
        call    void runVariant9(void)           ; runVariant9
        call    void runVariant10(void)                    ; runVariant10
        call    void runVariant11(void)                    ; runVariant11
        call    void runVariant12(void)                    ; runVariant12
        mov     ecx, 1
        call    void runVariant13(int)             ; runVariant13
        mov     ecx, 2
        call    void runVariant13(int)             ; runVariant13
        mov     ecx, 3
        call    void runVariant13(int)             ; runVariant13
        xor     eax, eax
        add     rsp, 40                             ; 00000028H
        ret     0
main    ENDP