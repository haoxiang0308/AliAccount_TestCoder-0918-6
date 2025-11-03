class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Algum som genérico"
  end

  def nome
    @nome
  end
end

class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Au au!"
  end

  def raca
    @raca
  end
end

class Gato < Animal
  def initialize(nome, cor)
    super(nome)
    @cor = cor
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Miau!"
  end

  def cor
    @cor
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
gato = Gato.new("Frajola", "Preto")

puts "#{cachorro.nome} faz: #{cachorro.fazer_som}"
puts "Raça: #{cachorro.raca}"

puts "#{gato.nome} faz: #{gato.fazer_som}"
puts "Cor: #{gato.cor}"