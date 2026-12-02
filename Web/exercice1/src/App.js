import React, { Component } from 'react';
import './App.css';
import Chatton from './Chatton'; // <--- IMPORTANT : PAS d'accolades autour de Chatton

class App extends Component {
    render() {
        return (
            <div className="App">
                <div className="css-liste">
                    <Chatton />
                    <Chatton />
                    <Chatton />
                    <Chatton />
                </div>
            </div>
        );
    }
}

export default App;