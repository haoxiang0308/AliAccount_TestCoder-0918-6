#!/usr/bin/env groovy

// Ejemplo de cadenas interpoladas en Groovy
def name = "Juan"
def age = 30
def city = "Madrid"

// Interpolación de cadenas con comillas dobles
def message1 = "Hola, mi nombre es ${name}, tengo ${age} años y vivo en ${city}."
println message1

// Interpolación con expresiones
def price = 25.50
def tax = 2.50
def total = "El precio total con impuestos es de ${price + tax} euros."
println total

// Interpolación con llamadas a métodos
def text = "groovy"
def capitalized = "La primera letra de '${text}' es '${text.capitalize()}'."
println capitalized

// Interpolación en cadenas multilínea
def multiline = """
Datos del usuario:
  Nombre: ${name}
  Edad: ${age}
  Ciudad: ${city}
  Año de nacimiento: ${new Date().year - age}
"""
println multiline