# Función para calcular la desviación estándar
calcular_desviacion <- function(datos) {
  if (is.numeric(datos) && length(datos) > 1) {
    desviacion <- sd(datos)
    return(desviacion)
  } else {
    stop("El vector debe ser numérico y contener al menos dos elementos.")
  }
}