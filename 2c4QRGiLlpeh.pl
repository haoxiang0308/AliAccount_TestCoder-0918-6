% База фактов о семье на языке Prolog

% Предикаты для родительских отношений
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, olga).
parent(maria, sergey).
parent(ivan, natalia).
parent(ivan, alexei).
parent(olga, evgeny).
parent(sergey, tatyana).
parent(sergey, dmitriy).

% Предикаты для брачных отношений
married(anna, petr).
married(maria, vladimir).
married(ivan, elena).
married(olga, andrey).
married(sergey, ekaterina).

% Предикаты для полов
male(petr).
male(ivan).
male(sergey).
male(alexei).
male(evgeny).
male(dmitriy).

female(anna).
female(maria).
female(olga).
female(natalia).
female(tatyana).
female(ekaterina).
female(elena).
female(andrey).

% Правила для родственных отношений
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).

% Правило для братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Правило для братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Правило для сестер
sister(X, Y) :- sibling(X, Y), female(X).

% Правило для дедушек
grandfather(X, Z) :- parent(X, Y), parent(Y, Z), male(X).

% Правило для бабушек
grandmother(X, Z) :- parent(X, Y), parent(Y, Z), female(X).

% Правило для детей
child(X, Y) :- parent(Y, X).

% Правило для супругов
spouse(X, Y) :- married(X, Y).
spouse(Y, X) :- married(X, Y).