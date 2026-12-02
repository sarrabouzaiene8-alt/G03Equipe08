import React, { useState } from 'react';
import { donnees } from './Data';
import './ex2.css';

function Ex2() {
  // 1. On initialise l'état avec les données importées
  const [hobbies, setHobbies] = useState(donnees);

  // 2. Fonction handleChange (comme indiqué dans le TD)
  const handleChange = (id) => {
    // On utilise map pour créer un nouveau tableau sans modifier l'ancien (immutabilité)
    const nouvellesDonnees = hobbies.map((hobby) => {
      if (hobby.id === id) {
        // On retourne une copie de l'objet avec "completed" inversé
        return { ...hobby, completed: !hobby.completed };
      }
      return hobby;
    });
    // On met à jour l'état avec le nouveau tableau
    setHobbies(nouvellesDonnees);
  };

  return (
    <div className="container-ex2">
      <h2>Mes Hobbies</h2>
      {hobbies.map((hobby) => (
        <div key={hobby.id} className="ligne-hobby">
          <label>
            <input
              type="checkbox"
              checked={hobby.completed}
              onChange={() => handleChange(hobby.id)}
            />
            {hobby.text}
          </label>
        </div>
      ))}
    </div>
  );
}

export default Ex2;