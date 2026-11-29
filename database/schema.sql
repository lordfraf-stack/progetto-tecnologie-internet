-- Tabella dei giocatori registrati
CREATE TABLE utenti (
  id SERIAL PRIMARY KEY, --- regole: primary significa che è un codice unico mai ripetuto 
  username VARCHAR(50) UNIQUE NOT NULL, --- testo lungo massimo 50 carratteri /// regole : due righe non possono avere los tesso valore+duecampo obbligatorio 
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  data_registrazione TIMESTAMP DEFAULT NOW() --- regole: se non dice niete mette data e ora attuali 
);

-- Tabella delle buche del gioco
CREATE TABLE livelli (
  id SERIAL PRIMARY KEY,
  nome VARCHAR(50) NOT NULL,
  par INTEGER NOT NULL, -- sto definendo che tipo di numero è 
  percorso JSONB
);

-- Tabella delle partite giocate
CREATE TABLE partite (
  id SERIAL PRIMARY KEY,
  utente_id INTEGER NOT NULL REFERENCES utenti(id) ON DELETE CASCADE, --- regole: il valore deve
  --essere l'id di un utente registrato + si cancella l'utente si cancellano anche le sue partite 
  data TIMESTAMP DEFAULT NOW(),
  colpi_totali INTEGER
);

-- Tabella dei colpi fatti in ogni buca di una partita
CREATE TABLE colpi (
  id SERIAL PRIMARY KEY,
  partita_id INTEGER NOT NULL REFERENCES partite(id) ON DELETE CASCADE, --- regole : il valoare deve essere l'id di una partita esistente 
  livello_id INTEGER NOT NULL REFERENCES livelli(id),
  numero_colpi INTEGER NOT NULL
);