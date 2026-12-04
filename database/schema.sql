-- =============================================
-- TABELLE DEL DATABASE GOLF 2D (MySQL)
-- Le righe che iniziano con -- sono commenti:
-- MySQL le ignora, servono solo a noi.
-- =============================================


-- Tabella dei giocatori registrati
CREATE TABLE utenti (
  id INT AUTO_INCREMENT PRIMARY KEY,               -- numero unico, si assegna da solo (1, 2, 3...)
  username VARCHAR(50) UNIQUE NOT NULL,            -- testo max 50 caratteri, obbligatorio, non ripetibile
  email VARCHAR(100) UNIQUE NOT NULL,              -- testo max 100 caratteri, obbligatorio, non ripetibile
  password VARCHAR(255) NOT NULL,                  -- la password cifrata, obbligatoria
  data_registrazione TIMESTAMP DEFAULT CURRENT_TIMESTAMP  -- data e ora, messa in automatico
);


-- Tabella delle buche del gioco
CREATE TABLE livelli (
  id INT AUTO_INCREMENT PRIMARY KEY,               -- numero unico della buca
  nome VARCHAR(50) NOT NULL,                       -- nome della buca, obbligatorio
  par INT NOT NULL,                                -- colpi "giusti" per finire la buca
  percorso JSON                                    -- posizione di ostacoli e buca (dati liberi)
);


-- Tabella delle partite giocate
CREATE TABLE partite (
  id INT AUTO_INCREMENT PRIMARY KEY,               -- numero unico della partita
  utente_id INT NOT NULL,                          -- chi ha giocato (id della tabella utenti)
  data TIMESTAMP DEFAULT CURRENT_TIMESTAMP,        -- quando, messa in automatico
  colpi_totali INT,                                -- colpi totali della partita
  FOREIGN KEY (utente_id) REFERENCES utenti(id) ON DELETE CASCADE
  -- collegamento: utente_id deve essere un utente esistente;
  -- se l'utente viene cancellato, si cancellano anche le sue partite
);


-- Tabella dei colpi fatti in ogni buca di una partita
CREATE TABLE colpi (
  id INT AUTO_INCREMENT PRIMARY KEY,               -- numero unico della riga
  partita_id INT NOT NULL,                         -- di quale partita (id della tabella partite)
  livello_id INT NOT NULL,                         -- in quale buca (id della tabella livelli)
  numero_colpi INT NOT NULL,                       -- quanti colpi in quella buca
  FOREIGN KEY (partita_id) REFERENCES partite(id) ON DELETE CASCADE,
  -- collegamento: partita_id deve essere una partita esistente;
  -- se la partita viene cancellata, si cancellano anche i suoi colpi
  FOREIGN KEY (livello_id) REFERENCES livelli(id)
  -- collegamento: livello_id deve essere una buca esistente
);