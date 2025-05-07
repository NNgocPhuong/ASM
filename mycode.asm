.Model small
.stack 100
.data
    n db 210
    
.code
    Main proc
        Mov ax,@data
        Mov ds, ax 
        
        xor cx, cx
        xor ax, ax  
        
        Mov bl,10  
       
        Mov al,n
        
 LapLai:
        test al,al
        je ketThuc        
        div bl 
         
        and ah,01h 
        ;cmp ah,0
        jz DemTang
        
        xor ah,ah
        jmp LapLai
              
        
 DemTang:
         inc cx  
         xor ah,ah
         jmp LapLai
 
 ketThuc: Mov dl, cl
          add dl,30h
          Mov ah,02h
          Int 21h
    Main endp
    
End Main