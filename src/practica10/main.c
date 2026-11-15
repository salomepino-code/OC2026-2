#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#define SENSORS 2

extern void _set_bit(unsigned char*,unsigned char);
extern unsigned char _get_bit(unsigned char,unsigned char);
void update_temp( int *temps);
void update_flags( int *temps,int *last_temps, unsigned char *flags);
void print_flag(unsigned char flags);

int main(void)
{
	srand(time(NULL));
	int temps[SENSORS] = {25,25};
	int last_temps[SENSORS] = {25,25};
	unsigned char flags[SENSORS] = {0b00000001,0b00000001};

	printf("\n\r SENSOR 1: ~%d °C",temps[0]);
	print_flag(flags[0]);
	printf("\n\r SENSOR 2: ~%d °C",temps[1]);
	print_flag(flags[1]);

	int opcion;

do {
	
	printf("\n\r[1] Actualizar");
	printf("\n\r[2] Salir");
	printf("\n\rElige opcion: ");
	scanf("%d", &opcion);

	switch (opcion)
	{
	case 1:
		update_temp(temps);
		update_flags(temps, last_temps, flags);

		printf("\n\r SENSOR 1: ~%d °C ",temps[0]);
		print_flag(flags[0]);
		printf("\n\r SENSOR 2: ~%d °C ",temps[1]);
		print_flag(flags[1]);
		break;

	case 2:
		printf("\n\rFIN DE PROGRAMA\n\n\r"); 
		break;
	
	default:
		break;
	}
	
}while(opcion != 2);

	return 0;
}


void update_temp( int *temps)
{
	int min = -5,max = 5;
	for(int i = 0 ; i < SENSORS; i++)
	{
		temps[i]+=rand() % (max - min + 1) + min;
	}
}

void update_flags( int *temps,int *last_temps, unsigned char *flags)
{
	for (int i = 0; i < SENSORS; i++) {
        int diferencia = temps[i] - last_temps[i];
        int cambio_signo = diferencia;
        if (cambio_signo < 0) {
            cambio_signo = -cambio_signo;
        }

        flags[i] = 0;

        if (diferencia > 0) {
            _set_bit(&flags[i], 5);      // U
        } else if (diferencia < 0) {
            _set_bit(&flags[i], 4);      // D
        }

        if (cambio_signo == 0) {
            _set_bit(&flags[i], 0);      // N
        } else if (cambio_signo == 1) {
            _set_bit(&flags[i], 1);      // O
        } else if (cambio_signo == 2) {
            _set_bit(&flags[i], 2);      // T
        } else {
            _set_bit(&flags[i], 3);      // G
        }

        last_temps[i] = temps[i];
    }
}


void print_flag(unsigned char flag)
{
	if (_get_bit(flag, 0) == 1) {
        printf(" - ");
    }
    else if (_get_bit(flag, 5) == 1) {  // subió
        if (_get_bit(flag, 1) == 1)
            printf(" > ");
        else if (_get_bit(flag, 2) == 1)
            printf(" >> ");
        else
            printf(" >>> ");
    }
    else {  // bajó
        if (_get_bit(flag, 1) == 1)
            printf("<");
        else if (_get_bit(flag, 2) == 1)
            printf("<<");
        else
            printf("<<<");
    }
}