include \masm32\include\masm32rt.inc



.data

  evenmsg db "numero par", 13,10,0

  oddmsg db "numero impar", 13,10,0



.code



main :



  mov ax, 8h

  and ax, 1h 		; #1

  jz even_num

  jnz odd_num 		; #2



even_num:

  push offset evenmsg	; #3

  call StdOut

  jmp exitx



odd_num:

  push offset oddmsg	; #4

  call StdOut

  jmp exitx



exitx:



end main				; #5