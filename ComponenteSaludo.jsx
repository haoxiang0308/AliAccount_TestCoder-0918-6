import React from 'react';

const SaludoPersonalizado = ({ nombre }) => {
  return (
    <div>
      <h1>Hola, {nombre}!</h1>
    </div>
  );
};

export default SaludoPersonalizado;
