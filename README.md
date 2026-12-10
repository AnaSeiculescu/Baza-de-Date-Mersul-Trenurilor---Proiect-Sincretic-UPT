# Mersul trenurilor

## Descrierea proiectului

Aplicație pentru gestionarea mersului trenurilor,
a rutelor, stațiilor, orarelor și vânzării biletelor.

Proiect realizat în cadrul disciplinei Proiect Sincretic II A: 
Utilizarea si proiectarea bazelor de date.

## Tehnologii utilizate

- PostgreSQL – baza de date
- Java Spring Boot – backend
- React – frontend

## Diagrama bazei de date (Entity-Relationship Diagram)

![Diagrama bazei de date](docs/erd-mersul-trenurilor.png)

[Versiunea editabilă a diagramei](docs/erd-mersul-trenurilor.drawio)

## Funcționalități

- Gestionarea trenurilor și a stațiilor
- Gestionarea rutelor și a orarelor
- Căutarea trenurilor între două stații
- Calcularea prețului biletelor
- Înregistrarea vânzărilor de bilete
- Generarea rapoartelor de încasări lunare



## Structura proiectului

Fișierele SQL se găsesc în folderul `database/`:

- `01_schema.sql` – crearea tabelelor și definirea constrângerilor
- `02_date_demo.sql` – introducerea datelor demonstrative
- `03_operatii.sql` – operații INSERT, UPDATE, DELETE și testarea constrângerilor
- `04_cautari.sql` – interogări pentru căutarea trenurilor
- `05_orare.sql` – interogări pentru plecări și sosiri
- `06_bilete.sql` – validarea traseelor, calcularea prețurilor și înregistrarea biletelor
- `07_rapoarte.sql` – rapoarte de încasări

## Instalarea și configurarea bazei de date

### Cerințe

Pentru executarea scripturilor SQL sunt necesare:

- PostgreSQL
- pgAdmin 4 sau un alt client SQL compatibil cu PostgreSQL
- Fișierele SQL din folderul `database/`

### Pași de instalare

1. Clonați repository-ul GitHub sau descărcați proiectul în format ZIP.
2. Deschideți pgAdmin 4 și conectați-vă la serverul PostgreSQL local.
3. Creați o bază de date nouă, goală, cu numele `mersul_trenurilor`.
4. Selectați baza de date creată și deschideți `Query Tool`.
5. Deschideți fișierul `database/01_schema.sql` și executați instrucțiunile pentru crearea tabelelor.
6. Deschideți fișierul `database/02_date_demo.sql` și executați instrucțiunile pentru introducerea datelor demonstrative.

După acești pași, baza de date conține structura și datele inițiale necesare proiectului.

## Executarea interogărilor SQL

Fișierele `03_operatii.sql` – `07_rapoarte.sql` conțin exemple de operații, căutări, validări și rapoarte.

Pentru executarea unei interogări:

1. Deschideți fișierul SQL dorit în `Query Tool`.
2. Selectați instrucțiunea pe care doriți să o executați.
3. Apăsați butonul Execute (F5).
4. Verificați rezultatul în secțiunea `Data Output` sau mesajele din `Messages`.

**Atenție:**

- În `03_operatii.sql` există teste care provoacă intenționat erori pentru verificarea constrângerilor bazei de date.
- Instrucțiunile INSERT care introduc bilete demonstrative trebuie executate o singură dată, pentru a evita înregistrările duplicate.
- Interogările SELECT pot fi executate repetat, fără modificarea datelor.

## Observații privind datele demonstrative

Trenurile, rutele, distanțele, orarele și tarifele sunt utilizate în scop educațional.

Orarul este considerat identic în fiecare zi, iar stațiile în care trenurile opresc efectiv sunt înregistrate în tabelul `orar_trenuri`.

Prețul unui bilet se calculează în funcție de distanța parcursă, rangul trenului și tipul de loc ales.
