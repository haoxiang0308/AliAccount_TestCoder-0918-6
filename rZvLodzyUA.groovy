#!/usr/bin/env groovy

// Definir algunas variables para demostrar interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"
def saldo = 1250.75

// Ejemplos de cadenas interpoladas en Groovy
println "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
println "Vivo en la ciudad de ${ciudad}."
println "Mi saldo bancario es de ${saldo} euros."

// Interpolación con expresiones
println "El próximo año tendré ${edad + 1} años."

// Interpolación con condiciones
def estado = edad >= 18 ? "mayor de edad" : "menor de edad"
println "Soy ${estado}."

// Interpolación con métodos
def nombreCompleto = "${nombre} ${apellido}".toUpperCase()
println "Mi nombre en mayúsculas es: ${nombreCompleto}"

// Interpolación en cadenas multilínea
def mensaje = """
Estimado ${nombre},
Le escribimos para informarle que su cuenta en ${ciudad} 
tiene un saldo de ${saldo} euros.
Atentamente,
El equipo de soporte
"""
println mensaje

// Usar interpolación con colecciones
def frutas = ["manzana", "plátano", "naranja"]
println "Me gustan las siguientes frutas: ${frutas.join(', ')}"

// Interpolación con mapas
def persona = [nombre: nombre, apellido: apellido, edad: edad]
println "Datos de la persona: ${persona.nombre} ${persona.apellido}, ${persona.edad} años"