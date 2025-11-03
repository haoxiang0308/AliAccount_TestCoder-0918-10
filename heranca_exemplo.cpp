#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(std::string n, int i) : nome(n), idade(i) {
        std::cout << "Construtor da classe Animal chamado para " << nome << std::endl;
    }

    // Método virtual para permitir polimorfismo
    virtual void fazerSom() {
        std::cout << nome << " está fazendo um som genérico." << std::endl;
    }

    // Método para mostrar informações do animal
    void mostrarInfo() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual para garantir limpeza adequada
    virtual ~Animal() {
        std::cout << "Destrutor da classe Animal chamado para " << nome << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {
        std::cout << "Construtor da classe Cachorro chamado para " << nome << std::endl;
    }

    // Sobrescrita do método fazerSom da classe base
    void fazerSom() override {
        std::cout << nome << " está latindo: Au au!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarRaca() {
        std::cout << "Raça: " << raca << std::endl;
    }

    // Destrutor da classe derivada
    ~Cachorro() {
        std::cout << "Destrutor da classe Cachorro chamado para " << nome << std::endl;
    }
};

// Função principal para demonstrar o uso das classes
int main() {
    std::cout << "=== Demonstração de Herança em C++ ===" << std::endl;

    // Criando um objeto da classe derivada
    Cachorro meuCachorro("Rex", 3, "Labrador");

    // Usando métodos herdados da classe base
    meuCachorro.mostrarInfo();

    // Usando método específico da classe derivada
    meuCachorro.mostrarRaca();

    // Usando método sobrescrito
    meuCachorro.fazerSom();

    std::cout << "\nFim do programa - Demonstrando destrutores..." << std::endl;

    return 0;
}