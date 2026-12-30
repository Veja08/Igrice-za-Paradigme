%Pravila igre:
%g je zelena zaba koja ide samo desno
%c je crvena zaba koja ide samo levo
%. prazno polje
%U jedan potez moze samo jedna zaba da se pomera na samo 2 nacina
%1. na susedno prazno polje, tjst g na desno, c na levo
%2. preskok preko jedne suprotne zabe na prazno polje


:- table gubitno/1. %Memoizacija, pamti rezultate predikata gubitno za svaku listu Stanje.

% 1. DEFINICIJA POBEDE / PORAZA (deklarativno)
gubitno(Stanje) :- %
    \+ (potez(Stanje, Sledece), gubitno(Sledece)). %Zagrada: ako postoji legalan potez iz stanje u sledece i ako sledece vodi protivnika u gubitak, onda je stanje nije gubitno

% 2. GENERATOR POTEZA (pattern matching nad listom)
% Zelene ('g') idu udesno:
potez(Stanje, Sledece) :- %Prvo pravilo za zelenu zabu
    append(Levi, [g, '.' | Desni], Stanje), %Deli trenutno stanje na levi deo, [g, .] i desni, posto su Levi i Desni nepoznate onda deli, ako ne moze radi backtracking dok ne nadje kad moze.
    append(Levi, ['.', g | Desni], Sledece). %Ako moze da se podeli spaja u Sledece, radi spajanje jer su vec Levi i Desni poznati a Sledece ne.
potez(Stanje, Sledece) :- %Drugo pravilo za zelenu zabu
    append(Levi, [g, c, '.' | Desni], Stanje), %Deli trenutno stanje na levi deo, [g, .] i desni, posto su Levi i Desni nepoznate onda deli
    append(Levi, ['.', c, g | Desni], Sledece). %Ako moze da se podeli spaja u Sledece, radi spajanje jer su vec Levi i Desni poznati a Sledece ne.

% Crvene ('c') idu ulevo:
potez(Stanje, Sledece) :- %Prvo pravilo za crvenu zabu
    append(Levi, ['.', c | Desni], Stanje), %Deli trenutno stanje na levi deo, [g, .] i desni, posto su Levi i Desni nepoznate onda deli
    append(Levi, [c, '.' | Desni], Sledece). %Ako moze da se podeli spaja u Sledece, radi spajanje jer su vec Levi i Desni poznati a Sledece ne.
potez(Stanje, Sledece) :- %Drugo pravilo za crvenu zabu
    append(Levi, ['.', g, c | Desni], Stanje), %Deli trenutno stanje na levi deo, [g, .] i desni, posto su Levi i Desni nepoznate onda deli
    append(Levi, [c, g, '.' | Desni], Sledece). %Ako moze da se podeli spaja u Sledece, radi spajanje jer su vec Levi i Desni poznati a Sledece ne.

% 3. IZBOR POTEZA ZA RACUNAR
% Prvo trazi potez koji protivnika ostavlja u gubitnom stanju;
% ako takvog nema, vraca prvi legalan potez.
ai_potez(Stanje, Sledece) :-
    potez(Stanje, Sledece),
    gubitno(Sledece), !. %Ako nadje gubitni potez staje (!)
ai_potez(Stanje, Sledece) :- %Ako nijedan potez ne vodi u gubitno stanje, uzima prvi potez i staje (!)
    potez(Stanje, Sledece), !. 



% 4. PETLJA IGRE
pocni :-
    Start = [g, g, g, '.', '.', c, c, c], %Tabla igre Primer lakse table covek pobedjuje [g, '.', '.', c], racunar pobedjuje[g, g, '.', '.', c, c]
    igraj(Start, covek).

igraj(Stanje, Ko) :-
    \+ potez(Stanje, _), !, %Ako nema nijednog legalnog poteza, prekida igru (!)
    ispisi(Stanje),
    (   Ko == covek
    ->  write('Nemas vise poteza - racunar pobedjuje.'), nl
    ;   write('Racunar nema vise poteza - ti pobedjujes.'), nl
    ).
igraj(Stanje, covek) :-
    ispisi(Stanje),
    write('Unesi sledece stanje kao listu: '),
    read(Sledece),
    potez(Stanje, Sledece), !, %Ako je validan ! sprecava da ode na ovo stanje ispod
    igraj(Sledece, racunar).
igraj(Stanje, covek) :-
    write('Taj potez nije dozvoljen iz ovog stanja.'), nl,
    igraj(Stanje, covek).
igraj(Stanje, racunar) :-
    ispisi(Stanje),
    ai_potez(Stanje, Sledece),
    write('Racunar igra -> '), write(Sledece), nl,
    igraj(Sledece, covek).

ispisi(Stanje) :-
    write('Tabla: '), write(Stanje), nl.