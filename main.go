package main

import (
	"fmt"
	"math/rand"
	"os"
	"time"
)

func worker(id int, jobs <-chan int, results chan<- string) {
	for job := range jobs {
		// Simula algum trabalho
		time.Sleep(time.Millisecond * time.Duration(rand.Intn(1000)))
		result := fmt.Sprintf("Worker %d processou o job %d\n", id, job)
		results <- result
	}
}

func main() {
	// Inicializa o gerador de números aleatórios
	rand.Seed(time.Now().UnixNano())

	// Cria canais
	jobs := make(chan int, 100)
	results := make(chan string, 100)

	// Inicia 3 workers
	for w := 1; w <= 3; w++ {
		go worker(w, jobs, results)
	}

	// Envia jobs para os workers
	go func() {
		for i := 1; i <= 10; i++ {
			jobs <- i
		}
		close(jobs)
	}()

	// Coleta os resultados
	var output string
	for a := 1; a <= 10; a++ {
		result := <-results
		output += result
	}

	// Gera um nome de arquivo aleatório
	rand.Seed(time.Now().UnixNano())
	filename := fmt.Sprintf("output_%d.txt", rand.Intn(10000))

	// Salva o resultado em um arquivo
	err := os.WriteFile(filename, []byte(output), 0644)
	if err != nil {
		fmt.Printf("Erro ao escrever no arquivo: %v\n", err)
		return
	}

	fmt.Printf("Resultados salvos no arquivo: %s\n", filename)
}