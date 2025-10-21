extern scanf, printf

section .data
    prompt db "Enter your name: " ,0
    prompt_in db "%s"
    prompt_out db "Hello %s" , 0
    name times 50 db 0

section .text
    global main
    main:
        sub rsp , 40
        
        lea rcx , [rel prompt]
        call printf

        lea rcx , [rel prompt_in]
        lea rdx , [rel name]
        call scanf

        lea rcx , [rel prompt_out]
        lea rdx , [rel name]
        call printf

        add rsp , 40
        ret