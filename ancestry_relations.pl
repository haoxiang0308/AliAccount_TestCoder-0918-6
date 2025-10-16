% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, ann).
parent(mary, sam).
parent(tom, lisa).
parent(tom, jack).

% 定义祖父关系规则：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 定义祖母关系规则：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 定义祖父母关系（不区分性别）
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 定义性别（可选，用于区分祖父和祖母关系）
male(john).
male(tom).
male(sam).
male(jack).

female(mary).
female(ann).
female(lisa).