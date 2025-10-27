% База фактов Prolog о семье

% Предикаты для родительских отношений
parent(anna, maria).
parent(anna, ivan).
parent(boris, maria).
parent(boris, ivan).
parent(maria, dmitry).
parent(maria, elena).
parent(pavel, dmitry).
parent(pavel, elena).
parent(ivan, alexei).
parent(ivan, svetlana).
parent(natalia, alexei).
parent(natalia, svetlana).

% Предикаты для пола
male(boris).
male(ivan).
male(dmitry).
male(alexei).
female(anna).
female(maria).
female(elena).
female(natalia).
female(svetlana).

% Предикаты для брака
married(anna, boris).
married(boris, anna).
married(maria, pavel).
married(pavel, maria).
married(ivan, natalia).
married(natalia, ivan).

% Правила для родственных отношений
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).