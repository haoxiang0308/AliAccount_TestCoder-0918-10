import React from 'react';

const GreetingComponent = ({ name = 'Usuario', greeting = 'Hola' }) => {
  return (
    <div>
      <h1>{greeting}, {name}!</h1>
      <p>¡Bienvenido al componente de saludo personalizado!</p>
    </div>
  );
};

export default GreetingComponent;