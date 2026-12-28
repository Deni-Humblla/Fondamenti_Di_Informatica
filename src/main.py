import psycopg # Per connessione a DB

# Funzione per connettersi al database con tutti i parametri necessari. 
# Password non presente in quanto segreta (i parametri di connessione al DB dovrebbero essere inseriti in un file .env)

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

# Cursor utilizzato per inviare query al db 
cursore = connessione.cursor()

def input_utente():
    return input("Inserisci la tua scelta: ").strip()


scelta = ""
while scelta != "5":

    print("-------------------------\n"
      "SISTEMA SPESE PERSONALI\n"
      "-------------------------\n"
      "1. Gestione Categorie\n"
      "2. Inserisci Spesa\n"
      "3. Definisci Budget Mensile\n"
      "4. Visualizza Report\n"
      "5. Esci\n"
      "-------------------------\n")

    scelta = input_utente()
    match scelta:
        case "1":
            print("Gestione Categorie")
        case "2":
            print("Inserisci Spesa")

        case "3":
            print("Definisci Budget Mensile")
        case "4":
            print("Visualizza Report")
        case "5":
            print("Esci")
        case _:
            print("Input non valido, riprova")