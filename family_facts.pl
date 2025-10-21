% Family facts database in Prolog

% Parents and their children
parent(alex, bob).
parent(alex, claire).
parent(mary, bob).
parent(mary, claire).
parent(bob, david).
parent(bob, emma).
parent(susan, david).
parent(susan, emma).
parent(claire, frank).
parent(john, frank).

% Gender facts
male(alex).
female(mary).
male(bob).
female(claire).
male(david).
female(emma).
male(frank).
female(susan).
male(john).

% Define relationships
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
child(Child, Parent) :- parent(Parent, Child).
son(Child, Parent) :- child(Child, Parent), male(Child).
daughter(Child, Parent) :- child(Child, Parent), female(Child).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Person, Sibling) :- sibling(Person, Sibling), male(Person).
sister(Person, Sibling) :- sibling(Person, Sibling), female(Person).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- grandparent(GF, GC), male(GF).
grandmother(GM, GC) :- grandparent(GM, GC), female(GM).