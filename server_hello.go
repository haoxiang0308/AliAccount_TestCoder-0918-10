package main

import (
	"fmt"
	"log"
	"net/http"
)

func helloHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hello")
}

func main() {
	http.HandleFunc("/", helloHandler)
	fmt.Println("Server starting on :9090")
	log.Fatal(http.ListenAndServe(":9090", nil))
}