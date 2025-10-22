% 定义父子关系的基本事实
parent(john, mary).
parent(john, bob).
parent(mary, alice).
parent(mary, tom).
parent(bob, lisa).
parent(alice, sarah).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（即祖孙关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性
male(john).
male(bob).
male(tom).

% 定义女性
female(mary).
female(alice).
female(lisa).
female(sarah).

% 祖孙关系的通用规则
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :- parent(Z, X), descendant(Z, Y).

% 祖先关系的通用规则
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).