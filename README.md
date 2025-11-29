# Raport Lucrare de Laborator Nr. 2

## Informații generale

**Student:** Darii Dumitru
**Grupa:** IAFR2301
**Profesor:** Borș Dumitru
**Disciplina:** Containerizare și virtualizare

---

## Tema lucrării

**Containerizarea aplicațiilor utilizând Docker**

---

## 1. Scopul și sarcinile lucrării

### Scopul lucrării
Studierea principiilor de funcționare a tehnologiei containerelor Docker, instalarea aplicației Docker Desktop, crearea și rularea unui container propriu, precum și învățarea utilizării fișierului Dockerfile și a sistemului de control al versiunilor GitHub.

### Sarcinile lucrării
- Instalarea Docker Desktop și verificarea funcționării
- Crearea unui repozitoriu GitHub pentru lucrare
- Crearea unui fișier Dockerfile pentru containerizarea unei aplicații
- Construirea unei imagini Docker personalizate
- Rularea și gestionarea containerelor Docker
- Documentarea procesului și salvarea fișierelor pe GitHub

---

## 2. Lista pașilor realizați

### 2.1 Instalarea Docker Desktop
S-a descărcat și instalat Docker Desktop de pe site-ul oficial pentru sistemul de operare corespunzător. Instalarea a fost verificată cu comanda:
```bash
docker --version
```

### 2.2 Crearea repozitoriului pe GitHub
S-a creat un repozitoriu nou cu numele `laborator2` pe GitHub, cu descrierea "Lucrare de laborator nr. 2 — Containerizarea cu Docker". Repozitoriul a fost clonat local:
```bash
git clone https://github.com/<utilizatorul_tău>/laborator2.git
cd laborator2
```

### 2.3 Crearea fișierului Dockerfile
S-a creat fișierul `Dockerfile` cu următoarea structură:
- Utilizarea imaginii de bază Ubuntu
- Actualizarea pachetelor și instalarea Python3
- Setarea directorului de lucru
- Copierea fișierului `main.py` în container
- Definirea comenzii de executare

De asemenea, s-a creat fișierul `main.py` cu un mesaj simplu de salut.

### 2.4 Construirea imaginii Docker
S-a construit imaginea Docker folosind comanda:
```bash
docker build -t lab2 .
```

S-a verificat crearea imaginii cu:
```bash
docker images
```

### 2.5 Rularea containerului
S-a pornit containerul bazat pe imaginea creată:
```bash
docker run --name mylab2 lab2
```

S-a verificat afișarea mesajului "Salutări din containerul Docker!" în consolă.

### 2.6 Gestionarea containerelor
S-au verificat containerele active și oprite folosind:
```bash
docker ps -a
```

S-au efectuat operații de oprire, ștergere și repornire a containerului:
```bash
docker stop mylab2
docker rm mylab2
docker run --name mylab2 lab2
```

### 2.7 Salvarea pe GitHub
Fișierele `Dockerfile` și `main.py` au fost adăugate în repozitoriu și trimise pe GitHub:
```bash
git add Dockerfile main.py
git commit -m "Adăugate Dockerfile și programul Python"
git push origin main
```

---

## 3. Capturi de ecran

### 3.1 Verificarea instalării Docker

![image1](/images/image1.png)
*Rezultatul comenzii docker --version în terminal*

### 3.2 Construirea imaginii Docker

![image2](/images/image2.png)
*Procesul de construire a imaginii cu comanda docker build -t lab2*

### 3.3 Lista imaginilor Docker

![image3](/images/image3.png)
*Rezultatul comenzii docker images, arătând imaginea lab2 creată*

### 3.4 Rularea containerului

![image4](/images/image4.png)
*Execuția comenzii docker run --name mylab2 lab2 și mesajul afișat*

### 3.5 Lista containerelor

![image5](/images/image5.png)
*Rezultatul comenzii `docker ps -a`, arătând containerul mylab2*

### 3.6 Ștergerea și repornirea containerulu

![image6](/images/image6.png)

---

## 5. Răspunsuri la întrebările de control

### 1. Ce este un container și cu ce se deosebește de o mașină virtuală?

Un container este o unitate software ușoară și portabilă care include o aplicație împreună cu toate dependențele sale (librării, fișiere de configurare, etc.), permițând rularea aplicației în mod consistent în orice mediu.

**Diferențele principale față de mașinile virtuale:**
- **Greutate:** Containerele sunt mult mai ușoare decât VM-urile, deoarece nu includ un sistem de operare complet, ci doar aplicația și dependențele sale
- **Performanță:** Containerele se pornesc în secunde, în timp ce VM-urile pot dura minute
- **Resurse:** Containerele partajează kernel-ul sistemului de operare gazdă, consumând mai puține resurse decât VM-urile care necesită un OS complet pentru fiecare instanță
- **Izolare:** VM-urile oferă izolare la nivel hardware, în timp ce containerele oferă izolare la nivel de proces
- **Portabilitate:** Containerele sunt mai portabile și mai ușor de distribuit

### 2. La ce se utilizează fișierul Dockerfile?

Dockerfile este un fișier text care conține o serie de instrucțiuni și comenzi necesare pentru a construi automat o imagine Docker. Acesta servește ca o "rețetă" pentru crearea imaginii.

Dockerfile se utilizează pentru:
- Definirea imaginii de bază (FROM)
- Instalarea pachetelor și dependențelor necesare (RUN)
- Copierea fișierelor în container (COPY/ADD)
- Setarea variabilelor de mediu (ENV)
- Configurarea directorului de lucru (WORKDIR)
- Expunerea porturilor (EXPOSE)
- Definirea comenzii care va rula la pornirea containerului (CMD/ENTRYPOINT)

Avantajul principal este că permite automatizarea și repetarea procesului de creare a imaginilor în mod consistent.

### 3. Ce face comanda docker build?

Comanda `docker build` construiește o imagine Docker din Dockerfile și din contextul specificat (de obicei directorul curent).

**Proces:**
- Citește instrucțiunile din Dockerfile pas cu pas
- Execută fiecare instrucțiune în ordine
- Creează un layer (strat) pentru fiecare instrucțiune executată
- Salvează imaginea finală cu un ID unic și, opțional, cu un tag specificat prin opțiunea `-t`

**Exemplu:**
```bash
docker build -t lab2 .
```
Unde:
- `-t lab2` specifică numele (tag-ul) imaginii
- `.` reprezintă contextul de build (directorul curent)

### 4. Care este diferența dintre o imagine (image) și un container?

**Imagine (Image):**
- Este un șablon read-only (numai citire) care conține aplicația și toate dependențele sale
- Reprezintă un snapshot static al aplicației
- Poate fi folosită pentru a crea multiple containere
- Este stocată local sau într-un registry (Docker Hub)
- Nu rulează, este doar o blueprintă

**Container:**
- Este o instanță rulabilă a unei imagini
- Reprezintă un proces activ care rulează aplicația
- Este read-write (poate fi modificat în timpul execuției)
- Poate exista în stări diferite: running, stopped, paused
- Mai multe containere pot fi create din aceeași imagine

**Analogie:** Imaginea este ca o clasă în programare, iar containerul este ca o instanță (obiect) a acelei clase.

### 5. Cum se pot șterge toate containerele și imaginile neutilizate în Docker?

**Pentru ștergerea containerelor:**

Ștergerea tuturor containerelor oprite:
```bash
docker container prune
```

Ștergerea tuturor containerelor (inclusiv cele active):
```bash
docker rm -f $(docker ps -aq)
```

**Pentru ștergerea imaginilor:**

Ștergerea imaginilor neutilizate (dangling):
```bash
docker image prune
```

Ștergerea tuturor imaginilor neutilizate:
```bash
docker image prune -a
```

**Ștergerea completă (containere, imagini, volume, rețele):**
```bash
docker system prune -a --volumes
```

Această comandă șterge:
- Toate containerele oprite
- Toate rețelele neutilizate
- Toate imaginile neutilizate
- Tot cache-ul de build
- Toate volume-urile (dacă se folosește flag-ul `--volumes`)

### 6. Ce se întâmplă dacă modificați conținutul fișierului main.py și rulați din nou docker build?

Dacă modificăm conținutul fișierului `main.py` și rulăm din nou `docker build`:

1. **Docker va detecta schimbarea:** Docker folosește un sistem de cache pentru fiecare layer. Când `main.py` este modificat, checksum-ul fișierului se schimbă.

2. **Cache-ul va fi invalidat:** Începând cu instrucțiunea `COPY main.py .`, Docker nu va mai putea folosi cache-ul și va reexecuta toate instrucțiunile ulterioare.

3. **Se va crea o nouă imagine:** Va fi construită o nouă versiune a imaginii cu același tag (în cazul nostru `lab2`), iar vechea imagine va rămâne fără tag (devine "dangling").

4. **Containerele existente nu sunt afectate:** Containerele deja create (cum ar fi `mylab2`) vor continua să folosească imaginea veche. Pentru a vedea modificările, trebuie să:
   - Ștergeți containerul vechi: `docker rm mylab2`
   - Creați un container nou din imaginea actualizată: `docker run --name mylab2 lab2`

**Concluzie:** Modificările din fișierele sursă necesită rebuild-ul imaginii și recrearea containerelor pentru a fi vizibile.

---
