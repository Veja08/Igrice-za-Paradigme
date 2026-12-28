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
    \+ (potez(Stanje, Sledece), gubitno(Sledece)). %Ako (potez(Stanje, Sledece) daje tacno ne postoji slecei potez i igra se zavrsava

% 2. GENERATOR POTEZA (pattern matching nad listom)
% Zelene ('g') idu udesno:
potez(Stanje, Sledece) :- %Prvo pravilo za zelenu zabu
    append(Levi, [g, '.' | Desni], Stanje),
    append(Levi, ['.', g | Desni], Sledece).
potez(Stanje, Sledece) :- %Drugo pravilo za zelenu zabu
    append(Levi, [g, c, '.' | Desni], Stanje),
    append(Levi, ['.', c, g | Desni], Sledece).

% Crvene ('c') idu ulevo:
potez(Stanje, Sledece) :- %Prvo pravilo za crvenu zabu
    append(Levi, ['.', c | Desni], Stanje),
    append(Levi, [c, '.' | Desni], Sledece).
potez(Stanje, Sledece) :- %Drugo pravilo za crvenu zabu
    append(Levi, ['.', g, c | Desni], Stanje),
    append(Levi, [c, g, '.' | Desni], Sledece).

% 3. IZBOR POTEZA ZA RACUNAR
% Prvo trazi potez koji protivnika ostavlja u gubitnom stanju;
% ako takvog nema, vraca prvi legalan potez.
ai_potez(Stanje, Sledece) :-
    potez(Stanje, Sledece),
    gubitno(Sledece), !. %Ako nadje takav potez staje (!)
ai_potez(Stanje, Sledece) :-
    potez(Stanje, Sledece), !. %Ako nijedan potez ne vodi u gubitno stanje, uzima prvi potez i staje (!)



% 4. PETLJA IGRE
pocni :-
    Start = [g, ., ., c], %Tabla igre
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