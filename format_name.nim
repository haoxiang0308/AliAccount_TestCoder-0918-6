import strutils, unicode
import random
import os

# Función para formatear un nombre completo
proc formatFullName(first, middle, last: string): string =
    # Función auxiliar para convertir palabra a formato título
    proc toTitleWord(word: string): string =
        if word.len == 0: return word
        var upperWord = word
        upperWord[0] = toUpper($word[0])[0]
        if word.len > 1:
            for i in 1..word.len-1:
                upperWord[i] = toLower($upperWord[i])[0]
        return upperWord
    
    # Convertir a título (primera letra mayúscula, resto minúscula)
    let firstName = toTitleWord(first)
    let middleName = toTitleWord(middle)
    let lastName = toTitleWord(last)
    
    # Construir nombre completo con espacio
    result = firstName & " " & middleName & " " & lastName

# Función para generar un nombre de archivo aleatorio
proc generateRandomFilename(): string =
    const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    var filename = ""
    
    randomize()
    for i in 1..12:
        let idx = rand(chars.high)
        filename.add(chars[idx])
    
    result = filename & ".txt"

# Programa principal
proc main() =
    # Definir partes del nombre
    let firstName = "juan"
    let middleName = "carlos"
    let lastName = "perez"
    
    # Formatear el nombre completo
    let formattedName = formatFullName(firstName, middleName, lastName)
    
    # Generar nombre de archivo aleatorio
    let filename = generateRandomFilename()
    
    # Guardar en el archivo
    writeFile(filename, formattedName)
    
    echo "Nombre formateado: " & formattedName
    echo "Guardado en: " & filename

main()
