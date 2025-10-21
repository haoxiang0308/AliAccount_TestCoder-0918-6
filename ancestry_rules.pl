% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲且Y是Z的母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（统称祖辈关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性和女性的示例事实（用于区分祖父和祖母）
male(tom).
male(bob).
male(jim).
female(ann).
female(liz).
female(pat).