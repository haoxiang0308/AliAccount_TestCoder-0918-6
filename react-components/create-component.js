const fs = require('fs');
const path = require('path');

// Generate random name
const randomName = 'WelcomeComponent_' + Math.random().toString(36).substring(2, 10) + '.jsx';

// Component content
const componentContent = `import React from "react";

const WelcomeComponent = () => {
  return (
    <div>
      <h1>Welcome to our React Application!</h1>
      <p>We are glad to have you here.</p>
    </div>
  );
};

export default WelcomeComponent;
`;

// Write the file
fs.writeFileSync(randomName, componentContent);
console.log(randomName);