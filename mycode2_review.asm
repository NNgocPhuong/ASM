.Model small
.stack 100
.Data 
    
    N EQU 5
    arr db 0,3,0,4,6
    
.Code
    Main proc
        Mov ax,@data
        Mov ds,ax
        xor cx,cx
        Mov cx,N
        xor si,si
        xor ax,ax
        
        Lea si, arr
        
        Lap:
        Cmp cx,0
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