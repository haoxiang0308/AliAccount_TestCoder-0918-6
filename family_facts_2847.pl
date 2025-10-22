% Family facts database in Prolog

% Parents and their children
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Male and female predicates
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Derived relationships
mother(Mother, Child) :-
    parent(Mother, Child),
    female(Mother).

father(Father, Child) :-
    parent(Father, Child),
    male(Father).

grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

grandmother(Grandmother, Grandchild) :-
    grandparent(Grandmother, Grandchild),
    female(Grandmother).

grandfather(Grandfather, Grandchild) :-
    grandparent(Grandfather, Grandchild),
    male(Grandfather).

sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Additional facts about family members
age(tom, 65).
age(bob, 40).
age(liz, 38).
age(ann, 15).
age(pat, 12).
age(jim, 8).

lives(tom, 'New York').
lives(bob, 'New York').
lives(liz, 'Boston').
lives(ann, 'New York').
lives(pat, 'New York').
lives(jim, 'New York').