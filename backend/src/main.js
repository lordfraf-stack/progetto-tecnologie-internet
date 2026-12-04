import express  from 'express';
import mysql from 'mysql2/promise'; // /promise gli dice di aspettare la risposta da mysql 


const server = express();
server.use(express.json());
const PORTA = 3000;

const connessione = mysql.createPool({
    host: 'localhost',
    port: 3306,
    user: 'golf',
    password: 'golf',
    database: 'golf2d',
    allowPublicKeyRetrieval: true ,  // ok perché il database è sullo stesso computer altrimenti errore 
    timezone: 'Z'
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


async function registra(richiesta,risposta){

    const username = richiesta.body.username;
    const email = richiesta.body.email;
    const password = richiesta.body.password;


    await connessione.query(
        'INSERT INTO utenti (username, email, password) VALUES (?, ?, ?)',
        [username, email, password]
    );


    risposta.json({ messaggio: 'utente registrato' });

}

server.post('/registrazione', registra);
server.get('/utenti', prendiUtente);
server.listen(PORTA,qunadoAccesso);

