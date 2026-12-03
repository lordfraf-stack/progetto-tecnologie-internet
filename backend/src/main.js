import express  from 'express';

const server = express();
const PORTA = 3000;

function rispondi(richiesta,risposta){
    risposta.send('ciao, il server di golf2d funziona');
}

server.get('/',rispondi);


function qunadoAccesso(){

    console.log('server acesso su http://localhost: '+ PORTA);

}

server.listen(PORTA,qunadoAccesso);