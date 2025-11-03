// Ejemplo de cadenas interpoladas en Groovy
def name = "Groovy"
def version = 3.0
def features = ["dynamic", "powerful", "java-compatible"]

// Cadena con interpolación de variable
def simpleInterpolation = "Lenguaje: $name"
println simpleInterpolation

// Cadena con interpolación de expresión
def expressionInterpolation = "Versión: ${version}"
println expressionInterpolation

// Cadena con interpolación de colección
def collectionInterpolation = "Características: ${features.join(', ')}"
println collectionInterpolation

// Cadena con interpolación más compleja
def complexInterpolation = "Nombre del lenguaje es ${name.toUpperCase()} y la versión es ${version + 0.1}"
println complexInterpolation