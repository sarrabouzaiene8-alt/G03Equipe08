import React from 'react';

function CaseCocher() {
    return (
        <div className="css-objet">
            <input type="checkbox" id="reponse" />
            <label htmlFor="reponse">Cocher la bonne réponse</label>
        </div>
    );
}

export default CaseCocher; // <-- TRÈS IMPORTANT : pas d'accolades {} ici