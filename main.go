package main

import (
	"fmt"
)

func main() {
	// Crear un slice vacío de enteros
	var numeros []int
	
	// Agregar elementos usando append
	numeros = append(numeros, 10)
	numeros = append(numeros, 20)
	numeros = append(numeros, 30)
	
	// También se puede agregar múltiples elementos
	numeros = append(numeros, 40, 50, 60)
	
	// Mostrar el slice
	fmt.Println("Slice final:", numeros)
	fmt.Printf("Longitud: %d, Capacidad: %d\n", len(numeros), cap(numeros))
	
	// Iterar sobre los elementos
	fmt.Println("\nElementos del slice:")
	for i, num := range numeros {
		fmt.Printf("Índice %d: Valor %d\n", i, num)
	}
}