package main

import (
	"fmt"
)

func main() {
	// Crear un slice vacío de enteros
	slice := []int{}

	// Agregar elementos al slice
	slice = append(slice, 10)
	slice = append(slice, 20)
	slice = append(slice, 30)
	slice = append(slice, 40)
	slice = append(slice, 50)

	// Imprimir el slice resultante
	fmt.Println("Slice con elementos agregados:", slice)
}
