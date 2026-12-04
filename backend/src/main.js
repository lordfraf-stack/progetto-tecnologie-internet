import express  from 'express';
import mysql from 'mysql2/promise'; // /promise gli dice di aspettare la risposta da mysql 


const server = express();
const PORTA = 3000;
const connessione = mysql.createPool({
    host: 'localhost',
    port: 3306,
    user: 'golf',
    password: 'golf',
    database: 'golf2d',
    allowPublicKeyRetrieval: true   // ok perché il database è sullo stesso computer
});

function rispondi(richiesta,risposta){
    risposta.send('ciao, il server di golf2d funziona');
}

server.get('/',rispondi);


function qunadoAccesso(){

    console.log('server acesso su http://localhost: '+ PORTA);

}

async function prendiUtente(richiesta,risposta) {

    const [righe] = await connessione.query('SELECT * FROM utenti');
    risposta.json(righe);       // per dati strutturati
    
}


server.get('/utenti', prendiUtente);


server.listen(PORTA,qunadoAccesso);

