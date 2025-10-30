# Função para gerar um histograma e salvar em um arquivo com nome aleatório
generate_histogram <- function(data = NULL, output_dir = ".", ...) {
  # Carregar o pacote grDevices se necessário para salvar arquivos
  if (!require(grDevices)) {
    stop("O pacote grDevices é necessário para salvar arquivos de imagem.")
  }
  
  # Gerar dados aleatórios se nenhum for fornecido
  if (is.null(data)) {
    data <- rnorm(1000)  # 1000 pontos de uma distribuição normal
  }
  
  # Gerar um nome de arquivo aleatório
  random_name <- paste0(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
  file_path <- file.path(output_dir, paste0(random_name, ".png"))
  
  # Criar o histograma e salvá-lo no arquivo
  png(file_path, width = 800, height = 600)
  hist(data, 
       main = "Histograma Gerado", 
       xlab = "Valores", 
       ylab = "Frequência", 
       col = "lightblue", 
       border = "black",
       ...)
  dev.off()
  
  # Retornar o caminho do arquivo salvo
  return(file_path)
}

# Exemplo de uso:
# caminho_arquivo <- generate_histogram()
# print(paste("Histograma salvo em:", caminho_arquivo))