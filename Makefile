NAME        = libasm.a

# Deteção do Sistema Operativo e Arquitetura
UNAME_S     := $(shell uname -s)
UNAME_M     := $(shell uname -m)

# Ficheiros fonte Assembly
SRCS        = ft_strlen.s \
              ft_strcpy.s ft_strcmp.s

OBJS        = $(SRCS:.s=.o)

# Configuração de compiladores consoante o ambiente
ifeq ($(UNAME_S), Darwin)
    ifeq ($(UNAME_M), arm64)
        # Mac M4 (Apple Silicon - ARM64)
        ASM         = clang
        ASMFLAGS    = -c
    else
        # Mac Intel (x86_64)
        ASM         = nasm
        ASMFLAGS    = -f macho64
    endif
else
    # Linux (x86_64 - Ambiente de Avaliação da 42)
    ASM         = nasm
    ASMFLAGS    = -f elf64
endif

CC          = gcc
CFLAGS      = -Wall -Wextra -Werror

# Regra principal
all: $(NAME)

# Criação da biblioteca estática
$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

# Compilação dos ficheiros .s em .o
%.o: %.s
	$(ASM) $(ASMFLAGS) $< -o $@

# Regra para compilar e testar com a tua main.c
test: all
	$(CC) $(CFLAGS) main.c -L. -lasm -o test_program
	./test_program

# Limpeza de ficheiros objeto
clean:
	rm -f $(OBJS)

# Limpeza total
fclean: clean
	rm -f $(NAME) test_program

# Recompilação completa
re: fclean all

.PHONY: all clean fclean re test
