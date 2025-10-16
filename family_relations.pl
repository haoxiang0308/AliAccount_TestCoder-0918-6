% 定义基本的家庭关系事实
parent(john, mary).
parent(john, jim).
parent(mary, lisa).
parent(mary, tom).
parent(jim, ann).
parent(jim, bob).
parent(lisa, sam).
parent(tom, eve).

% 定义男性和女性的事实
male(john).
male(jim).
male(tom).
male(bob).
male(sam).

female(mary).
female(lisa).
female(ann).
female(eve).

% 祖父关系规则：X是Y的祖父，如果X是Z的父亲且Z是Y的父亲，或者X是Z的父亲且Z是Y的母亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系规则：X是Z的祖母，如果X是Y的母亲且Y是Z的父亲或母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖父母关系规则：X是Z的祖父母，如果X是Y的父母且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子/孙女关系规则：Z是X的孙子/孙女，如果X是Y的父母且Y是Z的父母
grandchild(Z, X) :-
    parent(X, Y),
    parent(Y, Z).

% 曾祖父/曾祖母关系规则
greatgrandfather(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    male(X).

greatgrandmother(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z),
    female(X).

greatgrandparent(X, Z) :-
    parent(X, Y),
    parent(Y, W),
    parent(W, Z).