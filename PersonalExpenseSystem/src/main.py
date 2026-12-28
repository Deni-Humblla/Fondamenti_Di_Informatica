import psycopg # Per connessione a DB

# Funzione per connettersi al database con tutti i parametri necessari. 
# Password non presente in quanto segreta (i parametri di connessione al DB dovrebbero essere inseriti in un file .env)

def connessione_database():

    connessione = psycopg.connect(
        host="localhost",
        port=5432,
        dbname="GestioneSpese",
        user="postgres",
        password="Vmware1!"
    )

    return connessione

connessione = connessione_database()

# Cursor utilizzato per inviare query al db 
cursore = connessione.cursor()

def input_utente():
    return input("Inserisci la tua scelta: ").strip()

# Controlla se esiste almeno un record con lo stesso nome della categoria inserita dall'utente
# LOWER() serve per evitare che la ricerca sia case sensitive
def select_categoria(text):
    return cursore.execute('SELECT COUNT(*) FROM "GestioneSpesePersonali".categorie ' \
                            'WHERE LOWER(nome) = LOWER(%s)', [text])

# Serve a recuperare l'id della categoria in base al nome della categoria inserito dall'utente
def get_id_categoria(categoria):
    cursore.execute('SELECT id_categoria FROM "GestioneSpesePersonali".categorie' \
                    ' WHERE LOWER(nome) = LOWER(%s)', [categoria])
    risultato = cursore.fetchone()[0]

    if risultato is None:
        return None

    return risultato

# Serve a inserire la spesa 
def insert_spesa(data, importo, categoria, descrizione):
    cursore.execute('INSERT INTO "GestioneSpesePersonali".spese(data_spesa, importo, id_categoria, descrizione)' \
                    'VALUES (%s, %s, %s, %s)', (data, importo, categoria, descrizione))
    connessione.commit()

# Serve a inserire il budget mensile in base alla categoria
def insert_budget(categoria, mese, anno, budget):
    cursore.execute('INSERT INTO "GestioneSpesePersonali".budget(id_categoria, mese, anno, importo_limite) ' \
                    'VALUES(%s, %s, %s, %s)', (categoria, mese, anno, budget))
    connessione.commit()

def report1():
    cursore.execute('select a.nome, SUM(b.importo) as totale_speso ' \
                    ' from "GestioneSpesePersonali".categorie a, "GestioneSpesePersonali".spese b' \
                    ' where a.id_categoria = b.id_categoria' \
                    ' group by a.nome;')

def report2():
    cursore.execute('select b.mese, b.anno, a.nome, SUM(c.importo) as importo, b.importo_limite'
                    ' from "GestioneSpesePersonali".budget b,'
	                ' "GestioneSpesePersonali".spese c,'
	                ' "GestioneSpesePersonali".categorie a'
                    ' where'
                    ' a.id_categoria = c.id_categoria'
                    ' and a.id_categoria = b.id_categoria'
                    ' and EXTRACT(month from c.data_spesa) = b.mese'
                    ' and EXTRACT(year from c.data_spesa) = b.anno'
                    ' group by b.mese, b.anno, a.nome, b.importo_limite'
                    ' order by b.anno, b.mese, a.nome')

def report3():
    cursore.execute('SELECT s.data_spesa, a.nome, s.importo, s.descrizione'
                    ' FROM "GestioneSpesePersonali".categorie a,'
                    ' "GestioneSpesePersonali".spese s'
                    ' WHERE a.id_categoria = s.id_categoria'
                    ' ORDER BY s.data_spesa ASC;')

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
            categoria_utente = input("\nSeleziona la categoria da creare o controllare: ").strip()
            
            # Richiama la funzione per controllare che la categoria esiste con categoria_utente come parametro
            select_categoria(categoria_utente)

            # Fetchone in posizione 0 serve a recuperare solo il valore in quanto count(*) restituisce solo una riga con un valore. 
            categoria_exists = cursore.fetchone()[0]

            if categoria_exists > 0:
                
                print("\nLa categoria esiste già\n")
            
            else:

                descrizione = input("\nInserisci una descrizione per la nuova categoria: ").strip() 

                if descrizione.lower() == "esci":
                    print("Annullamento operazione")
                    break

                
                cursore.execute('INSERT INTO "GestioneSpesePersonali".categorie(nome, descrizione) ' \
                                'VALUES (%s, %s)', (categoria_utente, descrizione))
                
                connessione.commit() # Salva permanentemente le modifiche a database
                
                print("\nCategoria inserita con successo!\n")
        case "2":
            input_data = input("\nInserisci la data della spesa. \nAttenzione, il formato è YYYY-MM-DD: ").strip()
            
            input_importo = input("\nInserire l'importo della spesa: ").strip()

            input_categoria = input("\nInserire il nome della categoria in cui inserire l'importo: ").strip()

            input_descrizione = input("\nInserire la descrizione per la spesa o lasciare vuoto: ").strip()

            if int(input_importo) <= 0: 
                print("\nImporto non valido")
                break

            select_categoria(input_categoria)

            categoria_exists = cursore.fetchone()[0]

            if categoria_exists > 0:

                id_categoria = get_id_categoria(input_categoria)
                insert_spesa(input_data, input_importo, id_categoria, input_descrizione)
                print("\nSpesa inserita correttamente\n")

            else:
                print("\nLa categoria da te inserita non esiste\n")
                break
        

        case "3":
            input_anno = input("Inserire l'anno per impostare il limite di spesa: ").strip()
            
            input_mese = input("Inserire il mese per impostare il limite di spesa: ").strip()

            input_categoria = input("Inserire il nome della categoria: ").strip()

            input_budget = input("Inserire l'importo del budget: ").strip() 

            if int(input_budget) < 0:
                print("\nIl budget inserito è minore o uguale a 0\n")
                break

            select_categoria(input_categoria)

            categoria_exists = cursore.fetchone()[0]
            
            if categoria_exists == 0: 
                print("\nLa categoria da te inserita non esiste.\n")
                break

            id_categoria = get_id_categoria(input_categoria)
            insert_budget(id_categoria, input_mese, input_anno, input_budget)
                        
        case "4":
                        
            print("\nSeleziona il report dal seguente Menu:\n ")
            print("Menu Dei Report\n"
                    "   1. Totale spese per categoria\n"
                    "   2. Spese mensili vs budget\n"
                    "   3. Elenco completo delle spese ordinate per data\n"
                    "   4. Ritorna al menu principale\n")

            while True:
                match input_utente():
                    case "1":
                        report1()
                        
                        risultati = cursore.fetchall()
                        print(f"{'Categoria':<20}{'Totale Speso':>15}\n")
                        for riga in risultati:
                            print(f"{riga[0]:<20}{riga[1]:>15.2f}")
                        print("\n")

                    case "2":
                        report2()

                        risultati = cursore.fetchall()

                        for riga in risultati:
                            if riga[3] > riga[4]:
                                print(f"\n\n{'Mese:':<15} {riga[1]}-{riga[0]}\n")
                                print(f"{"Categoria:":<15} {riga[2]}\n"
                                    f"{"Budget:":<15} {riga[4]}\n"
                                    f"{"Speso:":<15} {riga[3]}\n"
                                    f"{"Stato:":<15} SUPERAMENTO BUDGET")

                            elif riga[3] <= riga[4]:
                                print(f"\n\n{"Mese:":<15} {riga[1]}-{riga[0]}\n")
                                print(f"{"Categoria:":<15} {riga[2]}\n"
                                    f"{"Budget:":<15} {riga[4]}\n"
                                    f"{"Speso:":<15} {riga[3]}\n"
                                    f"{"Stato:":<15} RIENTRATO NEL BUDGET")

                            else:
                                print("\nNessun budget presente.")
                            
                            print("-" * 40)

                        print("\n")

                    case "3":
                        report3()

                        risultati = cursore.fetchall()

                        print(f"\n{'Data':<15}{'Categoria':<20}{'Importo':>12}   {'Descrizione':<30}")
                        print("-" * 80)

                        for riga in risultati:
                            print(f"{str(riga[0]):<15}{riga[1]:<20}{riga[2]:>12.2f}   {riga[3] or ''}")

                        print("\n")                    
                        
                    case "4":
                        print("Tornato con successo al menu principale")
                        break

                    case _:
                        print("Valore inserito non valido, riprova.")


        case "5":
            print("Esci")
            break
        case _:
            print("Input non valido, riprova")

cursore.close()
connessione.close()