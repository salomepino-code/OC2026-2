Ejercicio 4: Mayor elemento de un arreglo (25 pts)
Se tiene un arreglo de enteros de 32 bits sin signo. La dirección de inicio viene en edx y el número de elementos en ecx (mayor que 0). La subrutina retorna en eax el valor del elemento mayor y en ebx su posición (índice, empezando en 0).
Ejemplo: arreglo {4, 19, 7, 19, 2} → eax = 19, ebx = 1 (primera aparición).