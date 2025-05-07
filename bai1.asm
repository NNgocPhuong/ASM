.Model small
.Stack 100h
.Data
   
    
.Code
    Main Proc
       xor ax,ax
       mov bx,2
       
       Lap:
       add ax,bx
       add bx,3
       cmp bx,182
       jbe Lap
        Main endp
        