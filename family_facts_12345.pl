% База фактов о семье (Family facts database in Prolog)

% Предикаты для обозначения родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(sergey, dmitriy).
parent(sergey, ekaterina).
parent(natalia, alexei).
parent(natalia, olga).

% Предикаты для обозначения пола
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
female(anna).
female(maria).
female(ekaterina).
female(olga).
female(natalia).
female(anna).

% Предикаты для обозначения братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для обозначения детей
child(X, Y) :- parent(Y, X).

% Предикат для обозначения бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- grandparent(X, Z), female(X).
grandfather(X, Z) :- grandparent(X, Z), male(X).

% Предикат для обозначения возрастных отношений (упрощенно)
older(anna, maria).
older(anna, ivan).
older(petr, maria).
older(petr, ivan).
older(maria, dmitriy).
older(maria, ekaterina).
older(ivan, alexei).
older(ivan, olga).