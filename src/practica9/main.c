#include <stdio.h>
#define MAX 6

extern int _minimo(int *arr,int);
extern int _maximo(int *arr,int len);
extern int _sumatoria(int *arr,int len);

int minimoC(int *arreglo,int len);
int maximoC(int *arreglo,int len);
int sumatoriaC(int *arreglo,int len);

int main(void)
{
    int arreglo[MAX] = {5,-2,9,22,-11,10};
	printf("\n ARREGLO:");	
	for(int i=0; i<MAX ; i++)
		printf("%d ",arreglo[i]);
    printf("\n\r Minimo: %d",minimoC(arreglo,MAX));
    printf("\n\r Minimo Ensamblador: %d\n\r",_minimo(arreglo,MAX));
	printf("\n\r Maximo Ensamblador: %d\n\r",_maximo(arreglo,MAX));
	printf("\n\r Sumatoria Ensamblador: %d\n\r",_sumatoria(arreglo,MAX));
	return 0;
}


int minimoC(int *arreglo,int len)
{
	int min = arreglo[0];
	for(int i=0; i<len;i++)
	{
		if( arreglo[i] < min)
			min = arreglo[i];
	}
	
	return min;
}

int maximoC(int *arreglo,int len)
{
	int max = arreglo[0];
	for(int i=0; i<len;i++)
	{
		if( arreglo[i] > max)
			max = arreglo[i];
	}
	
	return max;
}

int sumatoriaC(int *arreglo,int len)
{
	int sumatoria = 0;
	for(int i=0; i<len;i++)
	{
		sumatoria += arreglo[i];
	} 
	
	return sumatoria;
}