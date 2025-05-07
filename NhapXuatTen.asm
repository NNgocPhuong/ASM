.model small
.stack 100
.data
       
       thongBao db 'Hay nhap ten: $'
       thongBao1 db 13,10, ' Ten cua ban la: $' 
       chuoi db 200 dup('$')
.code

    Main proc   
        mov ax, @data
        mov ds, ax 
        ;Xor bx,bx
        
        Lea Dx, thongBao
        Mov ah,9
        int 21h
        
 ;Nhap: Mov ah,1
       Mov ah, 0ah
       ;int 21h
       lea dx, chuoi
       Int 21h
       
        Lea Dx, thongBao1
        Mov ah,9
        int 21h
        Lea Dx, chuoi+2
        Mov ah,9
        Int 21h       
        
    Main endp
    
End main