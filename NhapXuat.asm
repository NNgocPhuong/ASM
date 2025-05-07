.Model small
.Stack 100h
.Data
    ChaoTay DB 'Hello! $'
    ChaoTa DB 'Xin chao $'  
    ThongBao DB 'Go vao so dong cach: $'
    DRLF DB 13,10, '$'                  
    SoDRLF DB ?
.Code

    Main PROC
        ; khoi tao du lieu cho DS
        Mov Ax, @Data
        Mov Ds, Ax
        ; In ra thong bao va nhap so dong cach tu ban phim
        Lea Dx, ThongBao
        Mov Ah, 9
        Int 21h
        Mov Ah,1
        INT 21h   ; doc so dong cach
        AND Al,0Fh; doi ra he 2
        Mov SoDRLF, Al
        
        ;In chao Tay ra man hinh su dung ham 9 cua ngat 21h
        
        Lea Dx, ChaoTay
        Mov Ah, 9
        INT 21h
        ;In 5 dong trong 
        Lea Dx, DRLF 
        XOR CX,CX
        Mov Cl,SoDRLF
        Lap: INT 21h 
             Loop Lap
        ;In chao Ta ra man hinh su dung ham 9 cua ngat 21H
        Lea Dx, ChaoTa
        Mov ah,9
        INT 21h 
        ; Tro ve DOS dung ham 4ch
        Mov Ah, 4ch
        INT 21h
     Main Endp 
   