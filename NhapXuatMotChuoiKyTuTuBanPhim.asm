.model small
.stack 100h
.data 
    thongbao1 db 'nhap chuoi ky tu: $'
    thongbao2 db 13,10, 'chuoi ky tu vua nhap la: $'
    chuoi db 200 dup('$')
    
.code 
    Main proc
        
        Mov ax, @data
        Mov Ds, Ax
        
        ; hien thi thong bao 1
        
        Lea Dx, thongbao1
        Mov ah, 09h
        Int 21h
        
        ; Nhap chuoi 
        
        Mov ah, 0ah
        Lea dx,chuoi    
        Int 21h
        
        ;Hien thi thong bao 2
        
        Mov ah, 09h
        Lea Dx,thongbao2
        Int 21h
        
        ;thuc hien xuat chuoi da nhap
        
        Lea Dx, chuoi+2
        Mov ah, 09h
        int 21h
        
        Main endp
    End