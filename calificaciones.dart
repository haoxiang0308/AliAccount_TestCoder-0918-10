import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 8.5,
    'Español': 9.0,
    'Ciencias': 7.8,
    'Historia': 8.2,
    'Inglés': 9.5
  };

  print('Calificaciones almacenadas:');
  calificaciones.forEach((materia, calificacion) {
    print('$materia: $calificacion');
  });

  // Generar un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();
  
  // Guardar el Map en un archivo
  File archivo = File(nombreArchivo);
  List<String> lineas = [];
  
  calificaciones.forEach((materia, calificacion) {
    lineas.add('$materia:$calificacion');
  });
  
  archivo.writeAsStringSync(lineas.join('\n'));
  
  print('\nCalificaciones guardadas en el archivo: $nombreArchivo');
}

String generarNombreAleatorio() {
  Random random = Random();
  String letras = 'abcdefghijklmnopqrstuvwxyz';
  String numeros = '0123456789';
  String caracteres = letras + numeros;
  
  String nombre = 'calificaciones_';
  
  for (int i = 0; i < 8; i++) {
    nombre += caracteres[random.nextInt(caracteres.length)];
  }
  
  nombre += '.txt';
  
  return nombre;
}