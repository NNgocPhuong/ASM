.Model small
.Stack 100
.Data
    
   N equ 5
   arr db 0,3,6,7,8
   
.Code

    Main proc
        Mov ax,@data
        Mov ds,ax 
        xor ax,ax   
       
        xor cx,cx
        Mov cx,N
        Lea si,arr
        
        Lap:
        cmp cx,0
        je KetThuc
        cmp [si],0
        je Next
        add al,[si]
        inc si        
        dec cx 
        jmp Lap
        
        Next:
        inc si
        dec cx
        jmp Lap
        
        KetThuc:
       
        
    Main endp
    
    End main