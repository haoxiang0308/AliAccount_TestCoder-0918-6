% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(igor).
male(sergey).
male(alexander).
male(dmitry).
male(maxim).

% Женщины (Females)
female(olga).
female(anna).
female(maria).
female(elena).
female(irina).

% Родители (Parents)
% parent(X, Y) означает X - родитель Y (parent(X, Y) means X is parent of Y)
parent(igor, sergey).
parent(olga, sergey).
parent(igor, anna).
parent(olga, anna).
parent(sergey, alexander).
parent(sergey, dmitry).
parent(maria, alexander).
parent(maria, dmitry).
parent(anna, elena).
parent(anna, maxim).
parent(dmitry, elena).
parent(dmitry, maxim).
parent(alexander, irina).
parent(elena, irina).

% Браки (Marriages)
married(igor, olga).
married(sergey, maria).
married(anna, dmitry).
married(alexander, elena).

% Правила (Rules)
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).