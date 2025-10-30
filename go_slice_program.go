package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func main() {
	rand.Seed(time.Now().UnixNano())
	var mySlice []int

	// Agregar elementos al slice
	for i := 0; i < 10; i++ {
		element := rand.Intn(100) // Números aleatorios entre 0 y 99
		mySlice = append(mySlice, element)
	}

	// Generar nombre de archivo aleatorio
	filename := fmt.Sprintf("slice_%d.go", rand.Intn(10000))

	// Crear contenido del archivo
	content := fmt.Sprintf(`package main

import "fmt"

func main() {
	slice := []int{%v}
	fmt.Println("Slice generado:", slice)
}
`, mySlice)

	// Escribir archivo
	err := os.WriteFile(filename, []byte(content), 0644)
	if err != nil {
		fmt.Println("Error al escribir archivo:", err)
		return
	}

	fmt.Printf("Código Go generado en: %s\nContenido del slice: %v\n", filename, mySlice)
}