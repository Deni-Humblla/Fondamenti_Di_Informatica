REQUISITI PER L'ESECUZIONE

Interprete: Python 3.15.
Database: PostgreSQL 19.0.
Libreria esterna: psycopg (versione 3).

INSTALLAZIONE

Installare Python e PostgreSQL.
Installare psycopg tramite terminale:

macOS: python3 -m pip install psycopg
Windows: py -m pip install psycopg

Creare un database PostgreSQL denominato GestioneSpese e importare il file database.sql fornito nel progetto.

Verificare che i parametri di connessione del programma corrispondano alla configurazione del database locale.

COMPILAZIONE

Non è richiesta alcuna compilazione.

AVVIO DEL PROGRAMMA

Aprire il terminale nella cartella del progetto contenente la directory src, verificare che PostgreSQL sia attivo ed eseguire il seguente comando:

macOS: python3 src/main.py
Windows: py src/main.py