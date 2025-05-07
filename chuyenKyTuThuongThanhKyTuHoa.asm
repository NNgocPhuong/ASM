.model small
.stack 100h
.data 
    nhap db ' Nhap mot ky tu tu ban phim: $'
    xuat db ' Ky tu hoa cua ky tu vua nhap la: $'
    xuongDong db 13,10 , '$'
    
.code
    main proc 
    ; Khoi tao thanh ghi DS
    mov Ax, @Data
    Mov Ds, Ax
    
    ;Hien thi noi dung nhap mot ky tu thuong tu ban phim
    
    Lea Dx, nhap
    Mov Ah, 09h
    Int 21h
    
    ; thuc hien cong viec nhap mot ky tu tu ban phim
    
    Mov Ah, 01h
    Nhap_lai: Int 21h
    
    cmp al, 61h
    jl Nhap_lai
    cmp al, 7ah
    ja Nhap_lai
    
    Mov cl, al
    
    ; Xuong dong
    Mov Ah, 09h
    Lea Dx, xuongDong
    Int 21h
    
    ;Hien thi noi dung ky tu hoa vua nhap
    Lea Dx, xuat
    Mov ah, 09h
    int 21h
    
    ; Thuc hien cong viec hien thi ky tu hao cua ky tu vua nhap
    
   
    sub cl, 32
    mov Ah, 02h
    mov dl, cl
    Int 21h
    ; Tro ve Dos
    
    Mov ah, 4ch
    Int 21h
     
    Main Endp
    