#!/usr/bin/env groovy

// Definir algunas variables para la interpolación
def nombre = "Juan"
def apellido = "Pérez"
def edad = 30
def ciudad = "Madrid"

// Usar cadenas interpoladas en Groovy
def mensaje1 = "Hola, me llamo ${nombre} ${apellido} y tengo ${edad} años."
def mensaje2 = "Vivo en la ciudad de ${ciudad}."
def mensaje3 = "${nombre} ${apellido} tiene ${edad} años y reside en ${ciudad}."

// Crear un archivo con nombre aleatorio
def randomFileName = "salida_" + new Date().getTime() + "_" + new Random().nextInt(1000) + ".txt"
def archivo = new File(randomFileName)

// Escribir los mensajes interpolados en el archivo
archivo.withWriter('utf-8') { writer ->
    writer.writeLine(mensaje1)
    writer.writeLine(mensaje2)
    writer.writeLine(mensaje3)
}

println "Cadenas interpoladas guardadas en: ${randomFileName}"
println "Contenido del archivo:"
println mensaje1
println mensaje2
println mensaje3