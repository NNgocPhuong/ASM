.Model small
.stack 100
.data
    
    n db 212
    
.Code
    Main proc
        Mov ax,@data
        Mov ds, ax
        xor ax,ax
        Xor cx,cx
        Xor bx,bx
        mov bl,10
        Mov al,n
        Lap: 
        cmp ax,0
        je ketThuc
        div bl
        And ah,1
        jz DemTang
        xor ah,ah
        jmp Lap
        
        DemTang:
        inc cx
        jmp Lap
        
               
        ketThuc:
        Mov ah,4h
        Int 21h       
        
    Main endp
    
    End main