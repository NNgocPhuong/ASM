.Model small
.stack 100h
.Data 
    ThongBao DB 'Ky tu vua nhap la: $'
    DRLF DB 13,10,'$'
    kyTu DB ?,'$'
.Code
    Main Proc
        Mov Ax,@Data
        Mov DS, Ax
        
        Mov Ah, 1
        INT 21h
        Sub Al,20h
        Mov kyTu, AL
        
        Lea dx, DRLF              
        Mov ah, 9
        Int 21h
                      
        LEA DX, ThongBao
        Mov Ah,9
        Int 21h
        
        ;Mov Dl, kyTu
        ;Mov Ah,2
        ;INT 21h
        
        Lea Dx,kyTu
        Mov Ah,9
        Int 21h
        
        Mov Ah,4ch
        Int 21h
        
        Main endp