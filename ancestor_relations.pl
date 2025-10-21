% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义祖父关系规则（如果需要区分）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义性别（可选，用于区分祖父母类型）
female(ann).
female(liz).
female(pat).
male(tom).
male(bob).
male(jim).

% 定义祖先关系（更通用的关系）
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).