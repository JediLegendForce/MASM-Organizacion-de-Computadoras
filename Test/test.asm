TITLE suma y resta
;suma y resta enteros de 32 bits
.386
.model flat,stdcall ;modo protegido, llamadas a funciones MSWINDOWS
.stack 4096 ;omision es 1024
ExitProcess PROTO, dwExitCode:DWORD
Dumpregs PROTO

.code
main PROC
 mov eax,10000h ; eax =10000h
 add eax ,40000h ; eax = 50000h
 sub eax,20000h ; eax = 30000h
 call DumpRegs
 INVOKE ExitProcess,0
main ENDP
END main 