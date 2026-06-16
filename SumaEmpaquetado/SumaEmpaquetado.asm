TITLE Ejemplos con decimales empaquetados

; Demuestra la suma de decimales empaquetados.


INCLUDE C:\irvine\Irvine32.inc
includelib \Irvine\Irvine32.lib
includelib \masm32\lib\kernel32.lib
includelib \masm32\lib\user32.lib


.data
empaquetado_1 WORD 1039h
empaquetado_2 WORD 3782h
suma DWORD ?
.code
main PROC

; Inicializa suma e índice.
 mov suma,0
 mov esi,0
 
; Suma los bytes inferiores.
 mov al,BYTE PTR empaquetado_1[esi]
 add al,BYTE PTR empaquetado_2[esi]
 daa
 mov BYTE PTR suma[esi],al
 
; Suma los bytes superiores, incluye el acarreo.
 inc esi
 mov al,BYTE PTR empaquetado_1[esi]
 adc al,BYTE PTR empaquetado_2[esi]
 daa
 mov BYTE PTR suma[esi],al
 
; Suma el acarreo final, si hay.
 inc esi
 mov al,0
 adc al,0
 mov BYTE PTR suma[esi],al
 
; Muestra la suma en hexadecimal.
 mov eax,suma
 call WriteHex
 call Crlf
 exit
 
main ENDP
END main