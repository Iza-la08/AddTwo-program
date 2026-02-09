; Program: CalcExpression.asm
; Description: CAlculates A = (A + B) - (C + D)
; Laiza Mae Galendez

.386
.model flat, stdcall
.stack 4096
ExitProcess PROTO, dwExitCode:DWORD

.code
main PROC

	;Assign integer values to registers
	mov eax, 10		;A = 10
	mov ebx, 5		;B = 5
	mov ecx, 3		;C = 3
	mov edx, 2		;D = 2

	;Calculate (A + B)
	add eax, ebx	

	;Calculate (C + D)
	add ecx, edx	; ECX = C + D

	;Final Calculation: (A + B) - (C + D)
	sub eax, ecx	;EAX = (A + B) - (C + B)

	;Exit program
	INVOKE ExitProcess, 0

main ENDP
END main