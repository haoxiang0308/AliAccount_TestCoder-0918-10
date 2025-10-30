const { v4: uuidv4 } = require('uuid');

// Crear el objeto con métodos para obtener y establecer el nombre
const nombreObjeto = {
  _nombre: '', // Atributo privado para almacenar el nombre

  // Método para obtener el nombre
  getNombre: function() {
    return this._nombre;
  },

  // Método para establecer el nombre
  setNombre: function(nombre) {
    this._nombre = nombre;
  }
};

// Generar un nombre de archivo aleatorio
const nombreArchivo = `${uuidv4()}.js`;

// Guardar el objeto en un archivo con el nombre aleatorio
const fs = require('fs');
fs.writeFileSync(nombreArchivo, `const nombreObjeto = ${JSON.stringify(nombreObjeto, null, 2)}; module.exports = nombreObjeto;`);

console.log(`Objeto guardado en el archivo: ${nombreArchivo}`);