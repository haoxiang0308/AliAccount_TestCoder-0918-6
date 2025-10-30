% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mary, bob).
parent(mary, eve).

% 定义祖先关系的规则
% X是Y的祖先，如果X是Y的直接父亲
ancestor(X, Y) :- parent(X, Y).
% X是Y的祖先，如果X是Z的父亲，且Z是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义祖孙关系的规则
% X是Y的祖父，如果X是Y的祖先且X和Y之间隔了至少一代
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% 定义祖父和祖母关系
grandfather(X, Y) :- grandparent(X, Y), male(X).
grandmother(X, Y) :- grandparent(X, Y), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(mary).
female(liz).
female(pat).
female(ann).
female(eve).