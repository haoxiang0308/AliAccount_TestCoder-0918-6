#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor da classe base
    Animal(std::string n, int i) : nome(n), idade(i) {}

    // Método virtual para demonstrar polimorfismo
    virtual void fazerSom() {
        std::cout << nome << " está fazendo um som." << std::endl;
    }

    // Método para mostrar informações do animal
    void mostrarInfo() {
        std::cout << "Nome: " << nome << ", Idade: " << idade << " anos" << std::endl;
    }

    // Destrutor virtual
    virtual ~Animal() {
        std::cout << nome << " foi destruído." << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor da classe derivada
    Cachorro(std::string n, int i, std::string r) : Animal(n, i), raca(r) {}

    // Sobrescrita do método fazerSom
    void fazerSom() override {
        std::cout << nome << " está latindo: Au au!" << std::endl;
    }

    // Método específico da classe derivada
    void mostrarRaca() {
        std::cout << "Raça: " << raca << std::endl;
    }

    // Destrutor
    ~Cachorro() {
        std::cout << nome << " o cachorro foi destruído." << std::endl;
    }
};

// Exemplo de uso
int main() {
    // Criando um objeto da classe derivada
    Cachorro meuCachorro("Rex", 5, "Labrador");

    // Usando métodos da classe base
    meuCachorro.mostrarInfo();

    // Usando método sobrescrito
    meuCachorro.fazerSom();

    // Usando método específico da classe derivada
    meuCachorro.mostrarRaca();

    return 0;
}