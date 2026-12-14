.global _ft_strcmp
.text

_ft_strcmp:
	/*
	cbz - Compare and Branch if Zero

	verifica que o register x0 é nullo
	mov destino, origem. x2 é como se fosse a variable em C e a origem é o valor atribuido
	x0,x1,x2 ... têm 64 bits
	*/
	cbz x0, .handle_null
	cbz x1, .handle_null
	mov w2, #0

/*
ldrb - Load Register Byte  w3 (register), [ponteiro, int]
passa o valor para o register como se fosse um char c = s[int]
w1, w2, w3, w0... Sao registers com 8 bits
x1, x2, x3, x4... São registers com 64 bits
uxtw — Unsigned Extend Word
extends o register com8 bits para 64 bits
*/

/*
	cmp - comparação dos valores dos registores de 8 bits de memoria
*/

/*
b.ne .result
b - Branch
ne - not equal
ve se o os valores de comparação anterior sao iguais ou diferentes!
if (cmp w4, w3 != 0)
	.result
*/

.loop:
	ldrb w3, [x1, w2, uxtw]
	ldrb w4, [x0, w2, uxtw]
	cmp w4, w3
	b.ne .result
	cbz w4, .result
	add w2, w2, #1
	b .loop

.result:
	/*
	sub - subtração w0 guarda o valor, subtrai w2 com w3
	*/
	sub w0, w4, w3
	/*
		Escreve o valor de w0 de 8 bits num register de 64 bits
	*/
	ret

.handle_null:
	sub x0,x0, x1
	ret
