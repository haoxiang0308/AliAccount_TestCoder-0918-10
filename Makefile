# Makefile para compilar e executar o programa Haskell

.PHONY: build run clean

# Nome do executável
EXECUTABLE = random_file_writer
SOURCE = random_file_writer.hs

# Compila o programa
build:
	ghc $(SOURCE) -o $(EXECUTABLE)

# Executa o programa
run: build
	./$(EXECUTABLE)

# Executa com o interpretador (sem compilar)
run-interpreter:
	runhaskell $(SOURCE)

# Limpa arquivos compilados
clean:
	rm -f $(EXECUTABLE) *.o *.hi

# Testa o programa com entrada padrão
test:
	@echo "Testando o programa Haskell..."
	@echo -e "Linha 1 de teste\nLinha 2 de teste\n\n" | runhaskell $(SOURCE) || echo "Erro: Haskell não está instalado ou o programa tem problemas"