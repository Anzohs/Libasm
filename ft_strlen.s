	# **************************************************************************** #
	#                                                                              #
	#                                                         :::      ::::::::    #
	#   ft_strlen.s                                        :+:      :+:    :+:    #
	#                                                     +:+ +:+         +:+      #
	#    By: hugoladeiro <marvin@42.fr>                 +#+  +:+       +#+         #
	#                                                 +#+#+#+#+#+   +#+            #
	#    Created: 2026/12/13 12:02:37 by hugoladeiro       #+#    #+#              #
	#    Updated: 2026/12/13 12:02:40 by hugoladeiro      ###   ########.fr        #
	#                                                                              #
	# **************************************************************************** #

.global _ft_strlen
.text


_ft_strlen:
	cbz x0, .found
	mov x1, #0

.loop:
	ldrb w2, [x0, x1]

	cmp w2, #0
	b.eq .found

	add x1, x1, #1
	b .loop

.found:
	mov x0, x1
	ret
