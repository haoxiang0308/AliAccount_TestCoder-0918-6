% База фактов о семье

% Пол
male(alex).
male(bob).
male(charlie).
male(david).
female(eva).
female(fiona).
female(grace).
female(helen).

% Родительские отношения
parent(alex, bob).  % alex - родитель bob
parent(alex, fiona).
parent(eva, bob).
parent(eva, fiona).
parent(bob, david).
parent(bob, grace).
parent(fiona, helen).

% Брак
spouse(alex, eva).
spouse(eva, alex).
spouse(bob, grace).
spouse(grace, bob).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
son(X, Y) :- parent(Y, X), male(X).
daughter(X, Y) :- parent(Y, X), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).