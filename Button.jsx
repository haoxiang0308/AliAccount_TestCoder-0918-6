import React from 'react';

const Button = ({ onClick, children, disabled = false, variant = 'primary' }) => {
  const buttonClasses = `btn btn-${variant} ${disabled ? 'disabled' : ''}`;

  return (
    <button 
      className={buttonClasses}
      onClick={onClick}
      disabled={disabled}
    >
      {children}
    </button>
  );
};

export default Button;