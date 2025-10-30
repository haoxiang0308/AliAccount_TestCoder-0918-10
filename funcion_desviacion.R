# Función para calcular la desviación estándar
calcular_desviacion <- function(datos) {
  # Verificar que los datos sean numéricos
  if (!is.numeric(datos)) {
    stop("Los datos deben ser numéricos")
  }
  
  # Calcular la desviación estándar
  desviacion <- sd(datos, na.rm = TRUE)
  
  return(desviacion)
}

# Generar un nombre de archivo aleatorio
nombre_aleatorio <- paste0("desviacion_estandar_", sample(1000:9999, 1), ".R")

# Guardar la función en un archivo con nombre aleatorio
save(calcular_desviacion, file = nombre_aleatorio)

# Mostrar el nombre del archivo generado
cat("Función guardada en:", nombre_aleatorio, "\n")