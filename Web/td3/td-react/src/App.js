import React, { useState } from 'react';
import './ex1.css'; // Assurez-vous d'importer le CSS fourni

function Compteur() {
  // Déclaration de l'état "count" initialisé à 0
  const [count, setCount] = useState(0);

  // Fonction pour incrémenter le compteur
  const handleClick = () => {
    setCount(count + 1);
  };

  return (
    <div>
      <h1>{count}</h1>
      <button onClick={handleClick}>Cliquer ici</button>
    </div>
  );
}

export default Compteur;