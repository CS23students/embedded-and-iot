ORG 00H

MOV R0, #30H       

MOV A, @R0         
MOV R2, A
INC R0

MOV A, @R0         
MOV R3, A
INC R0

MOV A, @R0         
MOV R4, A

MOV A, R3
MOV B, R4
DIV AB

MOV R5, A        
MOV R6, B        


MOV A, R6         
MOV B, R4
DIV AB         
MOV A, R2          
MOV B, R4
DIV AB

MOV 41H, R5        
MOV 40H, A         
MOV 42H, B         

SJMP $
