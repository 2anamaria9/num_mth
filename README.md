//TEMA2

TASK1 - Numerical Music

	Acest task implica implementarea unui set de functii pentru procesarea semnalului audio.
Functiile sunt concepute sa lucreze impreuna pentru a procesa si analiza semnalele audio, 
permitand sarcini precum sinteza audio si aplicarea efectelor.

Functii:

*studio.m - comentarii asupra spectrogramelor

	*"Plain Loop" VS "Plain Sound" - diferențele apar din cauza surselor diferite ale semnalelor.
"Plain Loop” contine cu o varietate de frecvențe, ceea ce duce la o spectrogramă mai complexă. 
În schimb, "Plain Sound” are o structura mai simpla, de unde rezulta si o spectograma mai simpla.

	*"Plain Sound" VS "High Pass Sound" - o mare parte din energia semnalului "Plain Sound" se
concentreaza si pe frecventele mai joase in timp ce High Pass Sound" pastreaza frecventele inalte.

	*"Plain Sound" VS "Reverb Sound" - in functie de raspunsul la impuls, "Reverb Sound" poate
amplifica anumite frecvente de unde rezulta o schimbare a distributiei energiei in spectograma
comparativ cu "Plain Sound".

	1.stereo_to_mono

	*Media pe cele doua canale este calculata folosind functia mean, producand un singur semnal
mono prin combinarea canalelor stanga si dreapta, apoi se normalizeaza semnalul de iesire.

	2.spectogram

	*Se determina lungimea semnalului, se calculeaza numarul de ferestre si se initializeaza
matricea spectrogramei. Apoi, are loc procesarea ferestrelor:
		*se imparte semnalul in ferestre suprapuse de dimensiune window_size;
		*pentru fiecare fereastra, se extrage un segment;
		*se aplica Hanning;
		*se calculeaza FFT-ul;
		*se stocheaza valorile in coloana corespunzatoare din S;

	*Se construieste vectorul de frecvente prin calcularea rezolutiei de frecventa si generarea
frecventelor de la 0 la fs / 2;

	*De asemenea, se construieste vectorul de timp prin calcularea pasului de timp si generarea
momentelor de timp pentru fiecare fereastra.

	3.oscillator

	*Se creeaza un vector de timp de la 0 la dur cu pas 1/fs, excluzand punctul final pentru a
respecta durata si se genereaza un semnal sinusoidal;

	*Ulterior, se construieste anvelopa conform enuntului si se concateneaza rezultatele formand
anvelopa finala;

	*Se completeaza anvelopa cu zerouri daca este prea scurta sau o trunchiaza daca 
este prea lunga pentru a se potrivi cu lungimea semnalului, iar la final se aplica asupra 
semnalului.

	4.high_pass

	*Se calculeaza FFT a semnalului de intrare pentru a-l transforma in domeniul frecventei si
se genereaza frecvente pe baza lungimii semnalului si a ratei de esantionare;

	*Se creeaza o masca binara pentru a pastra frecventele peste cutoff_freq, se asigura simetria
conjugata prin oglindirea mastii, iar aceasta se aplica pe semnalul pe care s-a aplicat anterior
FFT;

	*Se calculeaza inversa FFT si se normalizeaza semnalul de iesire.

	5.apply_reverb

	*Se converteste raspunsul la impuls in mono folosind functia stereo_to_mono, se aplica o
convolutie rapida folosind functia fftconv si se normalizeaza semnalul de iesire.

TASK2 - Robotzii

	Acest task implica implementarea unui set de functii pentru interpolarea datelor folosind
metode de spline cubic si polinoame Vandermonde. Functiile sunt utile in aplicatii care necesita 
modelarea continua a datelor, cum ar fi traiectorii robotice sau aproximarea functiilor.

Functii:

	1.parse_data

	*Se utilizeaza fopen pentru a deschide fisierul si se citesc numarul de puncte si apoi vectorii
coloana cu n + 1 elemente.

	2.spline_c2

	*Se calculeaza numarul de segmente si se initializeaza matricea sistemului A si vectorul b. Se
calculeaza diferentele dintre noduri si sunt impuse urmatoarele conditii:
		*Conditiile de interpolare
			*si(xi) = yi;
			*s_n-1(xn) = yn;

		*Conditiile de continuitate
			*si(x_i+1) = s_i+1(x_i+1) (C^0)
			*si'(x_i+1) = s_i+1'(x_i+1) (C^1)
			*si''(x_i+1) = s_i+1''(x_i+1) (C^2)

		*Conditii la capete
			*s0''(x0) = 0
			*s_n-1''(xn) = 0

	*Dupa construirea lui A si b se obtin coeficientii din ecuatia A * coef = b.

	3.P_spline

	*Se calculeaza numarul de segmente si se initializeaza vectorul de iesire. Apoi, pentru fiecare
punct:
		*se identifica intervalul in care se afla;
		*se extrag coeficientii a,b,c,d si se calculeaza diferenta dintre punct si primul capat al
	intervalului;
		*in caz de extrapolare
			*daca punctul e mai mic decat x(1), se foloseste doar termenul constant al primului
		segment;
			*daca punctul e mai mare decat x(n + 1), se folosesc coeficientii a si c ai ultimului
		segment, pastrand b si d din ultima iteratie.

	*Se evalueaza polimnomul cubic pentru toate punctele, inclusiv cazurile de extrapolare.

	4.vandermonde

	*Se determina dimensiunea datelor si se initializeaza matricea Vandermond;

	*Se completeaza astfel incat V(i, j + 1) = x(i) ^ j;

	*Se rezolva sistemul liniar V * coef = y pentru a obtine coeficientii polinomului.

	5.P_vandermonde

	*Se determina gradul polinomului si se initializeaza vectorul de iesire;

	*Pentru fiecare punct, se calculeaza valoarea polinomului prin insumarea termenilor de tip
coef(j + 1) * punct ^ j.

TASK3 - Recommendations

	Acest task implica implementarea unui set de functii pentru a genera recomandari bazate pe un 
sistem de recomandare colaborativa folosind descompunerea valorilor singulare (SVD) si similaritatea
cosinus.

Functii:

	1.read_mat

	*Se utilizeaza functia csvread pentru a citi matricea numerica din fisier, sarind peste prima 
linie si prima coloana, presupuse a fi antete.

	2.preprocess

	*Se obtin dimensiunile matricei de intrare;

	*Pentru fiecare utilizator,se numara valorile nenule parcurgand coloanele si se stocheaza 
rezultatul intr-un vector;

	*Se creeaza un vector logic care marcheaza utilizatorii cu cel putin min_reviews recenzii si
se extrag randurile marcate ca valide din matricea originala.

	3.cosine_similarity

	*Se calculeaza produsul scalar al vectorilor;

	*Se calculeaza normele vectorilor;

	*Se impart cele doua valori pentru a obtine similaritatea cosinus.

	4.recommendations

	*Aceasta functie se imparte in mai multi pasi:
		*Citirea datelor, prin apelul functiei read_mat;
		*Preprocesarea, prin apelul functiei preprocess;
		*Descompunerea SVD, folosind functia svds pentru a obtine matricea V;
		*Extragerea vectorului tinta pentru liked_theme din V;
		*Calculul similaritatii prin apelul functiei cosine_similarity;
		*Setarea similaritatii pentru liked_theme la minus infinit;
		*Sortarea similaritatilor in ordine descrescatoare;
		*Selectarea primilor num_recoms indici ca recomandari.