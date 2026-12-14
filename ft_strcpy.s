# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    ft_strcpy.s                                        :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: hugoladeiro <marvin@42.fr>                 +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/12/13 12:02:25 by hugoladeiro       #+#    #+#              #
#    Updated: 2026/12/13 12:02:26 by hugoladeiro      ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

.global _ft_strcpy

.text


_ft_strcpy:
	cbz x0, .return_null
	cbz x1, .return_null
	mov x2, #0

.loop:
	ldrb w3, [x1, x2]
	strb w3, [x0, x2]
	cbz w3, .return
	add x2, x2, #1
	b .loop

.return_null:
	mov x2, x0
	mov x0, #0
	ret

.return:
	ret
