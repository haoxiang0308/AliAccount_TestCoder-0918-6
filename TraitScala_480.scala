trait ProcessadorDados {
  // Método abstrato: deve ser implementado pelas classes que usarem o trait
  def processar(dados: List[Int]): List[Int]

  // Método abstrato: valida se os dados são válidos
  def validar(dados: List[Int]): Boolean

  // Método concreto: usa os métodos abstratos para executar um fluxo completo
  def executar(dados: List[Int]): Option[List[Int]] = {
    if (validar(dados)) {
      Some(processar(dados))
    } else {
      None
    }
  }

  // Método concreto: calcula estatísticas básicas
  def estatisticas(dados: List[Int]): Map[String, Double] = {
    if (dados.isEmpty) {
      Map("media" -> 0.0, "maximo" -> 0.0, "minimo" -> 0.0)
    } else {
      val media = dados.sum.toDouble / dados.size
      val maximo = dados.max.toDouble
      val minimo = dados.min.toDouble
      Map("media" -> media, "maximo" -> maximo, "minimo" -> minimo)
    }
  }
}
