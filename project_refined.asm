.MODEL SMALL
.STACK 100H

.DATA  

   
log dw "Press 1 to login: $" 
id dw "Please enter your id: $" 
i db 0   
examinee db "teacher1",0,"teacher2",0   
examiner db "student1",0,"student2",0    
array db 20 dup(?)
s1_score db 10 dup(?)
s1_attempt dw 0 
s2_score db 10 dup(?)
s2_attempt dw 0                       

msgExaminer db "You are an examiner.$"
msgExaminee db "You are an examinee.$"  
msgNotFound db "Not found.$" 

show_ques db "Press 1 to show questions: "

examiner_menu db "Examiner Menu: $"
examiner_op1 db "1) Add Question $"
examiner_op2 db "2) Show History $"
examiner_op3 db "3) Logout $" 
choose db "Please choose an option: $"

a db "Give your answer: $"
score db 0
cor_msg db " Correct Answer$"  
incor_msg db " Incorrect Answer$"
scr_msg db "Your score is: $" 
neg_scr db "Negative score $"
 
examinee_menu db "Examiner Menu: $"
examinee_op1 db "1) See Question $"
examinee_op2 db "2) View History $"
examinee_op3 db "3) Logout $"
   

ques db "", 100 dup(0)
ques_count db 0
ans db "", 100 dup(0)   
update_msg db "Enter new question with options: $" 
update_alert db "(Press add \ at the end of each question & option set) $" 
update_ans db "Enter correct answer: $" 
q_c dw 0
a_c dw 0

history db 200 dup(?)     
hist_count db 0           
newline db 13, 10, "$"    
input_buffer dw 21, ?, 20 dup(?)  
logoutprompt db "Logging out"
resultprompt db "pass or fail"     

scores db 10 dup(0)
highest_msg db "Highest score is: $"

view_hist_msg db "Viewing History:$"   
how_many_ques db "How many question do you want to add? $"

count db 0  
want_q db 0  
end1 db "\$"  
logout1 db "Logging out.....$" 
ques_no db "No question found!$"

title1   DB  13, 10, "#############################################", 13, 10, "$"
title2   DB  "#                                           #", 13, 10, "$"
title3   DB  "#        WELCOME TO QUIZ MASTER!            #", 13, 10, "$"
title4   DB  "#                                           #", 13, 10, "$"
title5   DB  "#############################################", 13, 10, "$" 
             
             
.CODE
MAIN PROC

MOV AX,@DATA
MOV DS,AX


clean_screen:
    MOV AH, 06h   ; Scroll up function
    MOV AL, 0     ; Scroll entire screen
    MOV BH, 07h   ; Normal text attribute (white on black)
    MOV CX, 0000h ; Top-left corner
    MOV DX, 184Fh ; Bottom-right corner
    INT 10h       ; BIOS interrupt to clear screen

    MOV AH, 02h   ; Set cursor position
    MOV BH, 0     ; Page number
    MOV DH, 0     ; Row (0 = top)
    MOV DL, 0     ; Column (0 = left)
    INT 10h       ; Move cursor to top-left
 
welcome:
mov ah,9
lea dx,title1
int 21h 
mov ah,9
lea dx,title2
int 21h
mov ah,9
lea dx,title3
int 21h 
mov ah,9
lea dx,title4
int 21h 
mov ah,9
lea dx,title5
int 21h

mov ah,2
mov dl,13
int 21h
mov dl,10
int 21h

mov ah,9
lea dx,log
int 21h 

mov ah,1
int 21h
mov bl,al
sub bl,30h
cmp bl,1
je login
jne exit 

login:
    
    MOV AH, 06h   ; Scroll up function
    MOV AL, 0     ; Scroll entire screen
    MOV BH, 07h   ; Normal text attribute (white on black)
    MOV CX, 0000h ; Top-left corner
    MOV DX, 184Fh ; Bottom-right corner
    INT 10h       ; BIOS interrupt to clear screen

    MOV AH, 02h   ; Set cursor position
    MOV BH, 0     ; Page number
    MOV DH, 0     ; Row (0 = top)
    MOV DL, 0     ; Column (0 = left)
    INT 10h       ; Move cursor to top-left

    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h
    
    mov cx,5    
    
    mov ah,9
    lea dx,id
    int 21h 

    MOV CX, 8
    MOV SI, 0

input:  

    MOV AH, 1
    INT 21H
    MOV array[SI], AL
    INC SI
    LOOP input
    
    MOV SI, 0
    MOV DI, 0
    mov cl, 0

Examinee_loop:
    cmp cl, 2
    jl CompareExamineeLoop
    je next_check

CompareExamineeLoop:
    MOV BL, [array + SI]
    MOV BH, [examiner + DI]
    CMP BL, BH
    JNE NoMatchExaminee
    INC SI
    INC DI
    CMP BL, 0
    JE FoundExaminee
    CMP BH, 0
    JE NoMatchExaminee
    JMP CompareExamineeLoop

NoMatchExaminee:
    MOV SI, 0
    INC DI
    INC DI
    INC CL 
    JMP Examinee_loop

next_check:
    MOV SI, 0
    MOV DI, 0
    MOV CL, 0

Examiner_loop:
    cmp cl, 2
    jl CompareExaminerLoop
    je NoMatch

CompareExaminerLoop:
    MOV BL, [array + SI]
    MOV BH, [examinee + DI]
    CMP BL, BH
    JNE NoMatchExaminer
    INC SI
    INC DI
    CMP BL, 0
    JE FoundExaminer
    CMP BH, 0
    JE NoMatchExaminer
    JMP CompareExaminerLoop

NoMatchExaminer:
    MOV SI, 0
    INC DI
    INC DI
    INC CL 
    JMP Examiner_loop


FoundExaminer:  
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    mov ah, 09h
    lea dx, msgExaminer 
    int 21h
    
    ;examiner menu 
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h     
    mov ah, 9
    lea dx, examiner_menu
    int 21h  
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examiner_op1 
    int 21h 
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examiner_op2 
    int 21h
    
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examiner_op3 
    int 21h 
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, choose
    int 21h

    mov ah,1
    int 21h
    mov bl,al
    sub bl,30h
      
    cmp bl,2
    jl AddQuestion
    jg logout
     

AddQuestion:
    
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h
     
    mov ah, 9
    lea dx, how_many_ques
    int 21h  
    
    mov ah,1
    int 21h
    mov bl,al
    sub bl,30h
    mov want_q, bl 
    
    mov bh,count
    add bh,want_q 
    mov count,bh
    
    JMP AddQuestion2

AddQuestion2: 
    
    mov bl,want_q 
     
    cmp bl,0
    JG  AddQuestionInner 
    
    JLE FoundExaminer
    
AddQuestionInner: 
    
    mov bl,want_q
    dec bl
    mov want_q, bl
     
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h
    
    mov ah, 9
    lea dx, update_msg
    int 21h 

    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h
    
    mov ah, 9
    lea dx, update_alert
    int 21h  
    
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h

            
    jmp handleQ
    
handleQ:
 
    MOV SI, q_c
    MOV DI, a_c
    
inputQ: 
    MOV AH, 1
    INT 21H
    MOV ques[SI], AL
    
    MOV AL,end1 
    INC SI
    MOV q_c, SI
    cmp ques[SI-1],AL
    je  inputA  
    
    JMP inputQ 
     

inputA:
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h
    mov ah, 9
    lea dx, update_ans
    int 21h

    mov ah, 1
    int 21h
    mov ans[DI], al
        
    
    inc di

    mov ans[di], 0
    inc di
    mov a_c, di

    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h

    JMP AddQuestion2



FoundExaminee:  
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h 

    LEA DX, msgExaminee
    MOV AH, 09H
    INT 21H  
   
    
    ;examinee menu 
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h     
    mov ah, 9
    lea dx, examinee_menu
    int 21h  
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examinee_op1 
    int 21h 
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examinee_op2 
    int 21h
    
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, examinee_op3 
    int 21h 
    
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10 
    int 21h     
    mov ah, 9
    lea dx, choose
    int 21h 
    
    mov ah,1
    int 21h
    mov bl,al 
    sub bl,30h
    cmp bl,2
    JL handle_ques
    JG logout

handle_ques:
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h 
    
    mov al,count
    cmp al,0
    je no_ques
    mov cl,0 
    mov si,0
    mov di,0

quest: 
    
    cmp cl,count 
    jl  q1
    jge score_c

q1:
            
    MOV AL,end1
    cmp ques[SI],AL 
    je incr 
    mov al, ques[si]  
    mov ah, 2         
    mov dl, al        
    int 21h          
    inc si 
    jmp q1 

incr:
    inc cl
    inc si
     
    mov ah,2
    mov dl,13
    int 21h 
    mov ah,2
    mov dl,10 
    int 21h 
    
    mov ah,9
    lea dx,a
    int 21h

    mov ah,1
    int 21h
    mov bl,al 
    mov al,ans[di]
    inc di 
    inc di
    cmp bl,al
    je correct 
    
    mov ah,9
    lea dx,incor_msg
    int 21h
    
    mov bl,score
    dec bl
    mov score,bl
    
    mov ah,2
    mov dl,13
    int 21h 
    mov ah,2
    mov dl,10 
    int 21h
    
    jmp quest

correct:
    mov ah,9
    lea dx,cor_msg
    int 21h
    mov bl,score
    inc bl
    mov score,bl 
    
    mov ah,2
    mov dl,13
    int 21h 
    mov ah,2
    mov dl,10 
    int 21h
    
    jmp quest

score_c:
    mov ah,9
    lea dx,scr_msg
    int 21h
    mov dl, score
    cmp dl,0
    jge scr_x
     
    mov ah,9
    lea dx,neg_scr
    int 21h 
    jmp store_his

scr_x:
    mov ah, 2
    add dl, '0'
    int 21h
    jmp store_his 
    
store_his:
    MOV BL, [array + 7] 
    cmp bl,1
    je store1
    mov si,s2_attempt 
    mov bl,score
    mov s2_score[si],bl
    inc si 
    mov s2_attempt,si 
    jmp FoundExaminee
    
store1: 
    mov si,s1_attempt 
    mov bl,score
    mov s1_score[si],bl
    inc si 
    mov s1_attempt,si 
    jmp FoundExaminee

NoMatch:
    mov ah,2
    mov dl,13
    int 21h
    mov dl,10
    int 21h 
    LEA DX, msgNotFound
    MOV AH, 09H
    INT 21H 
    
no_ques:
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h     
    mov ah, 9
    lea dx, ques_no
    int 21h
    JMP FoundExaminee
    
logout: 
    mov ah, 2
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h     
    mov ah, 9
    lea dx, logout1
    int 21h
    JMP clean_screen

Exit:
    MOV AX, 4C00H
    INT 21H

MAIN ENDP
END MAIN