# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio
calcular_std_y_guardar <- function(datos, directorio = ".") {
  # Validar que los datos sean numéricos
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la desviación estándar
  desviacion_estandar <- sd(datos)
  
  # Generar nombre aleatorio para el archivo
  nombre_archivo <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
  nombre_archivo <- paste0(nombre_archivo, ".txt")
  
  # Crear ruta completa al archivo
  ruta_completa <- file.path(directorio, nombre_archivo)
  
  # Guardar el resultado en el archivo
  writeLines(paste0("Desviación estándar: ", desviacion_estandar), ruta_completa)
  
  # Retornar el nombre del archivo creado y el valor calculado
  return(list(
    archivo = nombre_archivo,
    desviacion_estandar = desviacion_estandar,
    ruta_completa = ruta_completa
  ))
}

# Ejemplo de uso:
# datos <- c(2, 4, 4, 4, 5, 5, 7, 9)
# resultado <- calcular_std_y_guardar(datos)
# print(resultado)
# cat("Archivo creado:", resultado$archivo, "\n")
# cat("Valor calculado:", resultado$desviacion_estandar, "\n")