import React from 'react';
import './App.css';
import CaseCocher from './CaseCocher'; // <-- PAS d'accolades autour de CaseCocher

function App() {
    return (
        <div className="App">
            <div className="css-liste">
                <CaseCocher />
                <CaseCocher />
                <CaseCocher />
                <CaseCocher />
            </div>
        </div>
    );
}

export default App;