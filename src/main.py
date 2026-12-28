import psycopg # Per connessione a DB
from getpass import getpass  # Per non visualizzare password inserita per connessione a DB

# Funzione per connettersi al database con tutti i parametri necessari. 
# Password non presente in quanto segreta
def connessione_database():

    connessione = psycopg.connect(
        host="localhost",
        port=5432,
        dbname="GestioneSpese",
        user="postgres",
        password=""
    )

    return connessione

connessione = connessione_database()

cursore = connessione.cursor()
