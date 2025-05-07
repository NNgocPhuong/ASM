.Model small
.stack 100
.Data
    ThongBao1 Db 'Hay nhap xau ky tu: $'
    ThongBao2 Db 10,13,'Xau sau khi xu ly: $'
.Code
    Main Proc
        Mov Ax,@Data
        Mov Ds, Ax
        
        ; hien thong bao 1
        Lea Dx,ThongBao1
        Mov Ah, 9
        Int 21h 
        
        ; Nhap xau ky tu
        Xor Cx,Cx
        Xor bx,bx
        Mov Ah,1
DocTiep:Int 21h
        Cmp Al, 13
        JE ThoiDoc
        INC Cx 
        Mov Bl,Al 
        push Bx 
        
        Jmp DocTiep
        
        ; hien thong bao 2 va xuat xkt
ThoiDoc:Lea Dx, ThongBao2
        Mov Ah, 9
        Int 21h 
        Mov Ah, 2
   
   Xuat:Pop Bx
        Mov Dl,Bl        
        Int 21h 
        dec cx
        cmp cx,0
        je done
        Jmp Xuat
          
    done:Mov Ah, 4ch
        Int 21h
Main endp 
end main
             