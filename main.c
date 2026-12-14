#include <printf.h>
#include <stdio.h>
#include <unistd.h>
#include <string.h>
#include <stdlib.h>

size_t ft_strlen(const char *str);
char *ft_strcpy(char *dst, const char *src);
int ft_strcmp(const char *s1, const char *s2);

int	main(void)
{

	const char *s = "Hello00000000000000000000000";
	char *c = malloc(sizeof(char) * 6);

	printf("Vamos testar a minha primeira funçao em asml %zu \n", ft_strlen("Hello"));
	printf("Vamos testar a minha primeira funçao em asml %zu \n", ft_strlen(""));
	printf("Vamos testar a minha primeira funçao em asml %zu \n", ft_strlen(NULL));
	printf("Vamos testar a minha primeira funçao em asml %s \n", ft_strcpy(NULL, "Hello"));
	printf("Vamos testar a minha primeira funçao em asml %s \n", ft_strcpy(c, NULL));
	printf("Vamos testar a minha primeira funçao em asml %s \n", ft_strcpy(c, "Hello"));
	free(c);
	c = malloc(ft_strlen(s) + 1);
	printf("Vamos testar a minha primeira funçao em asml %s \n", ft_strcpy(c, s));
	printf("Vamos ver o restutado %i\n", ft_strcmp("Hello", c));
	printf("Vamos ver o restutado %i\n", strcmp("Hello", c));
	free(c);
}
