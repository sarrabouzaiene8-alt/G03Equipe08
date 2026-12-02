import React, { Component } from 'react';

class Chatton extends Component {
    render() {
        return (
            <div className="css-objet">
                <input type="checkbox" id="chat" />
                <label htmlFor="chat">Chatton</label>
            </div>
        );
    }
}

export default Chatton; // Pas d'accolades ici